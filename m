From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusbp: init at 1.3.0 AND pololu-tic: init at 1.8.1
Date: Sat, 13 Jan 2024 19:29:58 +0000
Message-ID: <224796.rc1451592587@nixpkgs.nixlore.dev>
In-Reply-To: <224796.patch.1fdb3bb1c1f7@nixpkgs.nixlore.dev>
References: <224796@nixpkgs.nixlore.dev> <224796.patch.1fdb3bb1c1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224796#discussion_r1451592587
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libusbp/package.nix b/pkgs/by-name/li/libusbp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "libusbp";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pololu";
> +    repo = "libusbp";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    sha256 = "sha256-60xpJ97GlqEcy2+pxGNGPfWDnbIFGoPXJijaErOBXQs=";

Nowadays this is preferred:

```suggestion
    hash = "sha256-60xpJ97GlqEcy2+pxGNGPfWDnbIFGoPXJijaErOBXQs=";
```
