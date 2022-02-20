From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sun, 20 Feb 2022 10:24:03 +0000
Message-ID: <160246.rc810602612@nixpkgs.nixlore.dev>
In-Reply-To: <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r810602612
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    };
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "droidmote";
> +  version = "3.0.6";
> +
> +  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsurpported system: ${stdenv.hostPlatform.system}");

```suggestion
  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
```
