From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-02-02 -> nightly-2022-09-26
Date: Wed, 28 Sep 2022 20:15:14 +0000
Message-ID: <192999.rc982822424@nixpkgs.nixlore.dev>
In-Reply-To: <192999.rc982818119@nixpkgs.nixlore.dev>
References: <192999@nixpkgs.nixlore.dev> <192999.rc982818119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192999#discussion_r982822424
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ruffle/default.nix b/pkgs/applications/emulators/ruffle/default.nix
> @@ -9,27 +9,39 @@
> [...]
> +  version = "nightly-2022-09-26";
>  
>    src = fetchFromGitHub {
>      owner = "ruffle-rs";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-AV3zGfWacYdkyxHED1nGwTqRHhXpybaCVnudmHqWvqw=";
> +    sha256 = "o0geKXODFRPKN4JgW+Sg16uPhBS5rrlMCmFSc9AcNPQ=";

Key doesn't really *need* to be changed, though using a bare base64 hash is definitely uncommon.

I think the `sha256-` prefix should be added at the very least, since that matches what it was previously, making for a more concise diff. /shrug
