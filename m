From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:03:49 +0000
Message-ID: <104662.rc528654813@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528654813
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wavegain/default.nix b/pkgs/applications/audio/wavegain/default.nix
> @@ -1,7 +1,9 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "wavegain-1.3.1";
> +  name = "wavegain";
> +  version = "1.3.1";
> +
>    src = fetchFromGitHub {
>      owner = "MestreLion";
>      repo = "wavegain";

```suggestion
    repo = pname;
```
