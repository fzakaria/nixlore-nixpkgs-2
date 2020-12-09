From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedparser: keep 5.2.1 available for python-2.7
Date: Wed, 09 Dec 2020 19:06:49 +0000
Message-ID: <106457.rc539571201@nixpkgs.nixlore.dev>
In-Reply-To: <106457.patch.74742be4f0bc@nixpkgs.nixlore.dev>
References: <106457@nixpkgs.nixlore.dev> <106457.patch.74742be4f0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106457#discussion_r539571201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/feedparser/5.nix b/pkgs/development/python-modules/feedparser/5.nix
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
