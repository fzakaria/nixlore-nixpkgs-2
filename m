From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Mon, 24 Jan 2022 12:30:03 +0000
Message-ID: <156096.rc790696162@nixpkgs.nixlore.dev>
In-Reply-To: <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790696162
X-GitHub-Login: flokli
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

31e5b8dc2198eacec3e009e21fc8226486aa674e
