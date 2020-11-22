From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 10:54:21 +0000
Message-ID: <104530.rc528317389@nixpkgs.nixlore.dev>
In-Reply-To: <104530.rc528249988@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev> <104530.rc528249988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#discussion_r528317389
X-GitHub-Login: dwoffinden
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

Made it an option
