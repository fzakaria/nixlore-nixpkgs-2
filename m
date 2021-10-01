From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcat: init at unstable-2021-09-06
Date: Fri, 01 Oct 2021 23:01:11 +0000
Message-ID: <140202.rc720579921@nixpkgs.nixlore.dev>
In-Reply-To: <140202.patch.27c050932348@nixpkgs.nixlore.dev>
References: <140202@nixpkgs.nixlore.dev> <140202.patch.27c050932348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140202#discussion_r720579921
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/webcat/default.nix b/pkgs/tools/misc/webcat/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "webcat";
> +  version = "57a65558f0affac0b2f8f4831c52964eb9ad5386";
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/rumpelsepp/webcat.git";
> +    rev = version;

```suggestion
    rev = "57a65558f0affac0b2f8f4831c52964eb9ad5386";
```
