From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Mon, 24 Jan 2022 12:39:52 +0000
Message-ID: <156096.rc790703032@nixpkgs.nixlore.dev>
In-Reply-To: <156096.rc790696162@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.rc790696162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790703032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -612,6 +686,6 @@ stdenv.mkDerivation {
>      license = licenses.lgpl21Plus;
>      platforms = platforms.linux;
>      priority = 10;
> -    maintainers = with maintainers; [ eelco flokli kloenk ];
> +    maintainers = with maintainers; [ andir eelco flokli kloenk ];

added myself again.
