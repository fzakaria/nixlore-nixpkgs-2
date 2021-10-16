From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: init at 3.31
Date: Sat, 16 Oct 2021 19:47:01 +0000
Message-ID: <141868.rc730305456@nixpkgs.nixlore.dev>
In-Reply-To: <141868.rc730285044@nixpkgs.nixlore.dev>
References: <141868@nixpkgs.nixlore.dev> <141868.rc730285044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141868#discussion_r730305456
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    exec = pname;
> +    icon = pname;
> +    type = "Application";
> +    categories = "Utility";
> +  };
> +
> +  # The icon is also from the winbox AUR package (see above).
> +  icon = ./icon.png;

Do you mean the AUR package? The other "upsteam" would probably be [some form post like this one](https://forum.mikrotik.com/viewtopic.php?p=329202).
