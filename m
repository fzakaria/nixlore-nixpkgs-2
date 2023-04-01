From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Sat, 01 Apr 2023 12:41:55 +0000
Message-ID: <224144.rc1155106368@nixpkgs.nixlore.dev>
In-Reply-To: <224144.patch.64f44ea88038@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.patch.64f44ea88038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1155106368
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  pname = "ydata-profiling";
> +  version = "4.1.2";
> +  disabled = pythonOlder "3.7";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "ydataai";
> +    repo = pname;

```suggestion
    repo = "ydata-profiling";
```
