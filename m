From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: init at 3.31
Date: Wed, 20 Oct 2021 23:10:39 +0000
Message-ID: <141868.rc733208766@nixpkgs.nixlore.dev>
In-Reply-To: <141868.rc730285044@nixpkgs.nixlore.dev>
References: <141868@nixpkgs.nixlore.dev> <141868.rc730285044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141868#discussion_r733208766
X-GitHub-Login: ius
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

There doesn't seem to be a decent vendor source - you can't download that without logging in. There also don't appear to be too many icons in the nixpkgs repo (for good measure). I don't know, maybe fetching it from AUR isn't too bad.
