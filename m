From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Thu, 25 Nov 2021 00:02:08 +0000
Message-ID: <145166.rc756488821@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r756488821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "kuma-prometheus-sd"
> +    "kuma-dp"
> +  ]
> +, version ? "1.4.0"
> +, tags ? lib.optionals enableGateway ["gateway"]
> +, rev ? version
> +, sha256 ? "0agib3w5s270n5rhg54m3p4f21s5fhdrhaks374j7l21njs7xhqb"
> +, vendorSha256 ? "1fc5psvbd9bpc6c3y2cpx5dx8cgr2fcp7nln3kwfgbryahq2y8wl"

We are not overriding any of those and they can always be overriden by overrideAttr's. Lets remove them.
