From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Sun, 25 Jul 2021 23:11:27 +0000
Message-ID: <128141.rc676215507@nixpkgs.nixlore.dev>
In-Reply-To: <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev> <128141.patch.256af6b7422e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#discussion_r676215507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -604,6 +611,9 @@ let
>            ''}
>            ln -sf "${tt-rss-config}" "${cfg.root}/config.php"
>            chmod -R 755 "${cfg.root}"
> +          chmod -R 777 "${cfg.root}/${lockDir}"
> +          chmod -R 777 "${cfg.root}/${cacheDir}"
> +          chmod -R 777 "${cfg.root}/${feedIconsDir}"

No, 777 is bad.
