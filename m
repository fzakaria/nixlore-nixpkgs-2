From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-02-02 -> nightly-2022-09-26
Date: Wed, 28 Sep 2022 21:32:00 +0000
Message-ID: <192999.rc982879659@nixpkgs.nixlore.dev>
In-Reply-To: <192999.rc982818119@nixpkgs.nixlore.dev>
References: <192999@nixpkgs.nixlore.dev> <192999.rc982818119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192999#discussion_r982879659
X-GitHub-Login: SuperSandro2000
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

the sha256- prefix should be mainly kept because otherwise the hash is broken when sha256 is changed to hash.
