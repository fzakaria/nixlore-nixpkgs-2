From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xpaste: init at 1.5
Date: Thu, 17 Nov 2022 23:27:13 +0000
Message-ID: <201602.rc1025836525@nixpkgs.nixlore.dev>
In-Reply-To: <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
References: <201602@nixpkgs.nixlore.dev> <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201602#discussion_r1025836525
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "xpaste";
> +  version = "1.5";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "ossobv";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
