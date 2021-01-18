From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: init at 1.5
Date: Mon, 18 Jan 2021 11:35:46 +0000
Message-ID: <109736.rc559503605@nixpkgs.nixlore.dev>
In-Reply-To: <109736.patch.956f1a8e711d@nixpkgs.nixlore.dev>
References: <109736@nixpkgs.nixlore.dev> <109736.patch.956f1a8e711d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109736#discussion_r559503605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpi-imager/default.nix b/pkgs/tools/misc/rpi-imager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +mkDerivation rec {
> +  name = "rpi-imager";
> +  version = "1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "raspberrypi";
> +    repo = "${name}";

```suggestion
    repo = pname;
```
