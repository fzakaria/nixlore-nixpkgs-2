From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Thu, 26 Nov 2020 23:16:43 +0000
Message-ID: <100989.rc531250556@nixpkgs.nixlore.dev>
In-Reply-To: <100989.patch.9bd221d833cf@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev> <100989.patch.9bd221d833cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#discussion_r531250556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomet/default.nix b/pkgs/development/python-modules/geomet/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/geomet/geomet";
> +    license = licenses.asl20;
> +    description = "Convert GeoJSON to WKT/WKB (Well-Known Text/Binary), and vice versa.";
> +    maintainers = with maintainers; [ turion ris ];
> +  };
> +
> +}

```suggestion
  };
}
```
