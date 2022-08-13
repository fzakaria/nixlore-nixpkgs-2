From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Sat, 13 Aug 2022 12:06:48 +0000
Message-ID: <182981.rc945132211@nixpkgs.nixlore.dev>
In-Reply-To: <182981.patch.b4c4869942dc@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.patch.b4c4869942dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r945132211
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-wsgi-adapter/default.nix b/pkgs/development/python-modules/requests-wsgi-adapter/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    requests
> +  ];
> +
> +  # tests are not contained in pypi-release
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "WSGI Transport Adapter for Requests ";

```suggestion
    description = "WSGI Transport Adapter for Requests";
```
