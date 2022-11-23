From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] d2: init at 0.0.13
Date: Wed, 23 Nov 2022 04:25:54 +0000
Message-ID: <202355.rc1030010507@nixpkgs.nixlore.dev>
In-Reply-To: <202355.rc1029977779@nixpkgs.nixlore.dev>
References: <202355@nixpkgs.nixlore.dev> <202355.rc1029977779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202355#discussion_r1030010507
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/d2/default.nix b/pkgs/tools/text/d2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X oss.terrastruct.com/d2/lib/version.Version=${version}"
> +  ];
> +
> +  subPackages = [ "cmd/d2" ];

That is the default plugin and is already included in the binary.
