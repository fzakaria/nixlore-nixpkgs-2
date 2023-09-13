From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 03:48:39 +0000
Message-ID: <224881.rc1323906039@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1323906039
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole/default.nix b/pkgs/tools/networking/pihole/default.nix
> @@ -0,0 +1,256 @@
> [...]
> +    };
> +
> +  meta = {
> +    description = "A black hole for Internet advertisements";
> +    license = lib.licenses.eupl12;
> +    maintainers = with lib.maintainers; [ williamvds ];
> +    platforms = lib.platforms.linux;
> +  };

Can we add `meta.mainPackage`?
