From: "zbioe" <zbioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Thu, 25 Nov 2021 03:10:33 +0000
Message-ID: <145166.rc756542059@nixpkgs.nixlore.dev>
In-Reply-To: <145166.rc756488821@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.rc756488821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r756542059
X-GitHub-Login: zbioe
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

Many thank's for review. makes sense. I changed it to field inside set
