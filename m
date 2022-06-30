From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktunnel: init at 1.4.8
Date: Thu, 30 Jun 2022 14:03:02 +0000
Message-ID: <179416.rc911067857@nixpkgs.nixlore.dev>
In-Reply-To: <179416.rc908135096@nixpkgs.nixlore.dev>
References: <179416@nixpkgs.nixlore.dev> <179416.rc908135096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179416#discussion_r911067857
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ktunnel/default.nix b/pkgs/applications/networking/cluster/ktunnel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  vendorSha256 = "sha256-p9AYZWNO2oqLich0qzZYuAk55HqB6ttS66ORuNZ4rJg=";
> +
> +  preCheck = "export HOME=$(mktemp -d)";
> +
> +  # # TODO investigate why some tests are failing
> +  doCheck = false;

Thank you!
