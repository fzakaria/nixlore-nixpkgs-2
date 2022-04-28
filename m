From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.durus: init at 4.2
Date: Thu, 28 Apr 2022 12:18:57 +0000
Message-ID: <170642.rc860821066@nixpkgs.nixlore.dev>
In-Reply-To: <170642.patch.49eeda13c607@nixpkgs.nixlore.dev>
References: <170642@nixpkgs.nixlore.dev> <170642.patch.49eeda13c607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170642#discussion_r860821066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "durus.connection"
> +    "durus.file_storage"
> +    "durus.client_storage"
> +    "durus.sqlite_storage"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A python object persistence layer";

```suggestion
    description = "Object persistence layer";
```
