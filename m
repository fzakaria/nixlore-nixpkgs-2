From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Fri, 27 Oct 2023 02:06:20 +0000
Message-ID: <260518.rc1373997387@nixpkgs.nixlore.dev>
In-Reply-To: <260518.rc1358176657@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev> <260518.rc1358176657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#discussion_r1373997387
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/castopod.nix b/nixos/modules/services/audio/castopod.nix
> @@ -251,6 +249,7 @@ in
>          extraConfig = ''
>            try_files $uri $uri/ /index.php?$args;
>            index index.php index.html;
> +          client_max_body_size 512M;

Done.
