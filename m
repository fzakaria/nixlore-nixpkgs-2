From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Sun, 08 Oct 2023 05:30:15 +0000
Message-ID: <233892.rc1349629441@nixpkgs.nixlore.dev>
In-Reply-To: <233892@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1349629441
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hare-ev/default.nix b/pkgs/development/libraries/hare-ev/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-lB+ZPKGeYASV9oCE5iyDUCCPu2V07hqMXEktIY4fn1E=";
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
