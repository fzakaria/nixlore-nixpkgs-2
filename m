From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Wed, 06 Sep 2023 04:05:07 +0000
Message-ID: <239378.rc1316695001@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1315214232@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1315214232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1316695001
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    "aarch64-darwin" = "sha256-Fyt41VyjWuaRlF4ulwSo2yTX9jlBh/+syv53UxrC+jE=";
> +    "aarch64-linux" = "sha256-Dy3jxSxTBbuHJEKcchVlayIlUANkPMxuYcksO+18Te0=";
> +    "i686-linux" = "sha256-yG2ZSdZ0c+zf3cAn4Kkomlck5EjS8I0MHcJndInW4Ik=";
> +    "x86_64-darwin" = "sha256-iRB1+aYsXptR4ksIa0vtWIucx5aiqGy676fBDuvN/e4=";
> +    "x86_64-linux" = "sha256-2Vul/LrcdGncwf571Px06AwBKAt/qmlIUvbWC6TtWkI=";
> +  };
> +
> +  storageURL = "https://storage.yandexcloud.net/yandexcloud-yc/release";

This still could be written directly.
