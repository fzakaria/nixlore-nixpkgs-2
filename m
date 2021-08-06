From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Fri, 06 Aug 2021 09:46:38 +0000
Message-ID: <132082.rc684104182@nixpkgs.nixlore.dev>
In-Reply-To: <132082.rc683990766@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.rc683990766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r684104182
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,107 @@
> [...]
> +        cfg.package
> +      ];
> +
> +      script = ''
> +        nordvpn disconnect
> +        nordvpn set technology ${cfg.connect.technology}
> +        nordvpn logout
> +        nordvpn login --username ${cfg.connect.username} --password "$(cat ${cfg.connect.passwordFile})"

I am not the person to ask about that :sweat_smile:
