From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.urllib3: 1.26.4+matrix.1 -> 1.26.8+matrix.1
Date: Sun, 05 Jun 2022 15:39:15 +0000
Message-ID: <176391.rc889705443@nixpkgs.nixlore.dev>
In-Reply-To: <176391.patch.e17c1d5a52f1@nixpkgs.nixlore.dev>
References: <176391@nixpkgs.nixlore.dev> <176391.patch.e17c1d5a52f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176391#discussion_r889705443
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/urllib3/default.nix b/pkgs/applications/video/kodi/addons/urllib3/default.nix
> @@ -1,19 +1,21 @@
> [...]
>  
> +  sourceRoot = "source/script.module.urllib3";
> +
>    passthru = {
>      pythonPath = "lib";
> -    updateScript = addonUpdateScript {
> -      attrPath = "kodi.packages.urllib3";
> -    };

Maybe this should be commented out instead?
