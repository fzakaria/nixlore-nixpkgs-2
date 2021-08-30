From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipcalc: 0.41 -> 1.0.1
Date: Mon, 30 Aug 2021 16:39:33 +0000
Message-ID: <136157.rc698639106@nixpkgs.nixlore.dev>
In-Reply-To: <136157.rc698389090@nixpkgs.nixlore.dev>
References: <136157@nixpkgs.nixlore.dev> <136157.rc698389090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136157#discussion_r698639106
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipcalc/default.nix b/pkgs/tools/networking/ipcalc/default.nix
> @@ -1,20 +1,38 @@
> [...]
> +  meta = with lib; {
>      description = "Simple IP network calculator";
> -    homepage = "http://jodies.de/ipcalc";
> -    license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.all;
> +    homepage = "https://gitlab.com/ipcalc/ipcalc";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ];

it's good to keep it to make it easy for new maintainers to add themselves
