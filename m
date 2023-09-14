From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Thu, 14 Sep 2023 16:58:23 +0000
Message-ID: <227869.rc1326273542@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.9478a7ef8220@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.9478a7ef8220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1326273542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ] ++ dramatiq.optional-dependencies.redis;
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "fittrackee" ];
> +
> +  postInstall = ''
> +    mkdir -p $out/var/fittrackee-instance

```suggestion
    mkdir -p $out/var/share/fittrackee-instance
```
