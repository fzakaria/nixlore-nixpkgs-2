From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mbp2018-bridge-drv: init at 0.01
Date: Sun, 14 Feb 2021 17:59:41 +0000
Message-ID: <113093.rc575842877@nixpkgs.nixlore.dev>
In-Reply-To: <113093.patch.05af647258bf@nixpkgs.nixlore.dev>
References: <113093@nixpkgs.nixlore.dev> <113093.patch.05af647258bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113093#discussion_r575842877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mbp2018-bridge-drv";
> +  version = "b43fcc069da73e051072fde24af4014c9c487286";
> +
> +  src = fetchFromGitHub {
> +    owner = "MCMrARM";
> +    repo = "mbp2018-bridge-drv";
> +    rev = "0.01";

```suggestion
    rev = "${version}";
```
