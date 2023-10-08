From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Sun, 08 Oct 2023 05:21:28 +0000
Message-ID: <233892.rc1349628619@nixpkgs.nixlore.dev>
In-Reply-To: <233892@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1349628619
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-json/default.nix b/pkgs/development/libraries/hare-json/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-q/e8iFawECDi2T72Nbp9Nk3vzmMdup9vgyS3vhYUFEM=";
> +  };
> +
> +  nativeCheckInputs = [
> +    hare
> +  ];
> +
> +  preConfigure = ''

```suggestion
  preCheck = ''
```
