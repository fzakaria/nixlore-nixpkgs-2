From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperlink: init at 0.1.31
Date: Sat, 16 Sep 2023 08:49:41 +0000
Message-ID: <255416.rc1327933971@nixpkgs.nixlore.dev>
In-Reply-To: <255416.r1629936325@nixpkgs.nixlore.dev>
References: <255416@nixpkgs.nixlore.dev> <255416.r1629936325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255416#discussion_r1327933971
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hyperlink/default.nix b/pkgs/development/tools/hyperlink/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = version;
> +    hash = "sha256-ZmNw4NmDD0VWwnmNjxsA4y5gzVbTzshZLRYzaNJ4iGw=";
> +  };
> +
> +  cargoHash = "sha256-5j1Ziwk5uQNIKCRMZpJP4qR0tcyUUvT8i/KZbXq3WzI=";
> +
> +  meta = with lib; {
> +    description = "Very fast link checker for CI.";

```suggestion
    description = "Very fast link checker for CI";
```
