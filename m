From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash-bd: init at 1.02
Date: Sun, 29 Nov 2020 03:03:25 +0000
Message-ID: <92325.rc532141674@nixpkgs.nixlore.dev>
In-Reply-To: <92325.patch.1c3580eb58ab@nixpkgs.nixlore.dev>
References: <92325@nixpkgs.nixlore.dev> <92325.patch.1c3580eb58ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92325#discussion_r532141674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/bash-bd/default.nix b/pkgs/shells/bash/bash-bd/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "bash-bd";
> +  version = "1.02";
> +
> +  src = fetchFromGitHub {
> +    owner = "vigneshwaranr";
> +    repo = "bd";
> +    rev = "c497fe7d85ec13e75c087a0fc64e67eeb4a24b0c";

```suggestion
    rev = "v${version}";
```
