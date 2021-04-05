From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Mon, 05 Apr 2021 07:09:54 +0000
Message-ID: <108348.rc606953764@nixpkgs.nixlore.dev>
In-Reply-To: <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev> <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#discussion_r606953764
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "M=$(sourceRoot)"
> +  ];
> +
> +  buildFlags = [ "modules" ];
> +  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
> +  installTargets = [ "modules_install" ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
