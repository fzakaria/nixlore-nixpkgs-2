From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-pool: init at version 0.4.1
Date: Mon, 10 May 2021 22:13:51 +0000
Message-ID: <122485.rc629717133@nixpkgs.nixlore.dev>
In-Reply-To: <122485.r656126765@nixpkgs.nixlore.dev>
References: <122485@nixpkgs.nixlore.dev> <122485.r656126765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122485#discussion_r629717133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-pool.nix b/pkgs/applications/blockchains/lightning-pool.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "pool";
> +    rev = "v${version}";
> +    sha256 = "0wn9jp61hi2wdlxfk1wsyngxs4fsgjpbgjzsy1z2hj9l3ppig1kf";
> +  };
> +
> +  vendorSha256 = "06ama1z3ksq6125s0j6ddwc3ljbqfsyhmdx5y3knchyfjx3m9m15";
> +
> +  subPackages = ["cmd/pool" "cmd/poold"];

```suggestion
  subPackages = [ "cmd/pool" "cmd/poold" ];
```
