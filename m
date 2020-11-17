From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Tue, 17 Nov 2020 09:06:33 +0000
Message-ID: <101635.rc524991270@nixpkgs.nixlore.dev>
In-Reply-To: <101635.patch.084bee515809@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev> <101635.patch.084bee515809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#discussion_r524991270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser/5.x.nix b/pkgs/development/python-modules/feedparser/5.x.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/kurtmckee/feedparser";
> +    description = "Universal feed parser";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ domenkozar ];
> +  };
> +
> +}

```suggestion
  };
}
```
