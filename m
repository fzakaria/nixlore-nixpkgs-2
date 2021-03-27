From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotdl: init at 3.5.0
Date: Sat, 27 Mar 2021 22:19:02 +0000
Message-ID: <117782.rc602799059@nixpkgs.nixlore.dev>
In-Reply-To: <117782.patch.f8d6e28f7d0e@nixpkgs.nixlore.dev>
References: <117782@nixpkgs.nixlore.dev> <117782.patch.f8d6e28f7d0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117782#discussion_r602799059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytube/default.nix b/pkgs/development/python-modules/pytube/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "pytube";
> +    rev = "v${version}";
> +    sha256 = "0wjnhzmv1lxs3yb46ywmbqj3j60srsrs02f7c5v4d2zaw1mnc8zh";
> +  };
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];

```suggestion
```

see https://github.com/pytube/pytube/blob/v10.6.0/Pipfile#L6
