From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Mon, 08 May 2023 07:13:18 +0000
Message-ID: <226522.rc1187104758@nixpkgs.nixlore.dev>
In-Reply-To: <226522.rc1186736474@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.rc1186736474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1187104758
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  src = fetchurl {
> +    url = "https://getpublii.com/download/Publii-${version}.deb";
> +    hash = "sha256-GHGXu/z2L4aJG1O1THPIxnRBdPJOIVuQsZP0zhjTZlo=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  # dontWrapGApps = true;

Thanks for the explanation I appreciate it, it's already fixed so let me know if there is something else I can do to get it merged ✌🏻️😊
