From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcollectd: init at 0.11.99.0
Date: Tue, 14 Jul 2020 14:29:34 +0000
Message-ID: <93118.rc454399027@nixpkgs.nixlore.dev>
In-Reply-To: <93118.patch.7e90346e1605@nixpkgs.nixlore.dev>
References: <93118@nixpkgs.nixlore.dev> <93118.patch.7e90346e1605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93118#discussion_r454399027
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kcollectd/default.nix b/pkgs/tools/misc/kcollectd/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, extra-cmake-modules
> +, boost
> +, shared_mime_info
> +, rrdtool
> +}:
> +mkDerivation rec {
> +  pname = "kcollectd";
> +  version = "0.11.99.0";

```suggestion
  version = "0.11.99.0";
  
```
