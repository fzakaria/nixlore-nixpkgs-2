From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bin2c: init at unstable-2020-05-30
Date: Tue, 09 May 2023 19:45:53 +0000
Message-ID: <230835.rc1189064175@nixpkgs.nixlore.dev>
In-Reply-To: <230835.patch.ca4d51f5be88@nixpkgs.nixlore.dev>
References: <230835@nixpkgs.nixlore.dev> <230835.patch.ca4d51f5be88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230835#discussion_r1189064175
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bin2c/default.nix b/pkgs/development/tools/bin2c/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "bin2c";
> +    rev = "4300880a350679a808dc05bdc2840368f5c24d9a";
> +    sha256 = "sha256-PLo5kkN2k3KutVGumoXEB2x9MdxDUtpwAQZLwm4dDvw=";
> +  };
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  doCheck = true;

```suggestion
  doCheck = !stdenv.isDarwin;
```
