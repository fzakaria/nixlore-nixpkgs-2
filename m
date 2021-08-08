From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 03:07:10 +0000
Message-ID: <133075.rc684706151@nixpkgs.nixlore.dev>
In-Reply-To: <133075.r724859133@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.r724859133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r684706151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fsutil/default.nix b/pkgs/development/python-modules/python-fsutil/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-AqNHVA0QwWFjkKU2ztc/1n340BxJn0l9CrPeP7sjbw4=";
> +  };
> +
> +  buildInputs = [
> +    codecov
> +    coverage

```suggestion
```
we don't care about this.
