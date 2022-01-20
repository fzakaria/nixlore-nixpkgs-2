From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lziprecover: init at 1.22
Date: Thu, 20 Jan 2022 01:42:26 +0000
Message-ID: <153478.rc788283896@nixpkgs.nixlore.dev>
In-Reply-To: <153478.patch.8c3f139a9ae9@nixpkgs.nixlore.dev>
References: <153478@nixpkgs.nixlore.dev> <153478.patch.8c3f139a9ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153478#discussion_r788283896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lziprecover/default.nix b/pkgs/tools/compression/lziprecover/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  doCheck = true;
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "https://www.nongnu.org/lzip/lziprecover.html";
> +    description = "Data recovery tool for lzip compressed files";
> +    license = lib.licenses.gpl2Plus;
> +    platforms = lib.platforms.all;

Missing maintainer.
