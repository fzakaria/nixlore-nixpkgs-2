From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sat, 21 Nov 2020 22:23:56 +0000
Message-ID: <104530.rc528249988@nixpkgs.nixlore.dev>
In-Reply-To: <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.patch.7c45821d4c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528249988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dns-over-https.nix b/nixos/modules/services/networking/dns-over-https.nix
> @@ -0,0 +1,193 @@
> [...]
> +        "msftconnecttest.com",
> +        "nmcheck.gnome.org",
> +        "pool.ntp.org",
> +        "time.apple.com",
> +        "time.asia.apple.com",
> +        "time.euro.apple.com",
> +        "time.nist.gov",
> +        "time.windows.com",

Would you want to expand those? E.g. ubuntu.pool.ntp.org.
