From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Thu, 31 Dec 2020 16:11:53 +0000
Message-ID: <108055.rc550521411@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r550521411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "pi-hole";
> +    repo = "FTL";
> +    rev = version;
> +    sha256 = "00lzsa91p7557lyvy2avihlmqrbqcifyqqs9p9x9ixp034pgjpi2";
> +  };
> +
> +  enableParallelBuilding = true;
> +

```suggestion
```

Set by cmake.
