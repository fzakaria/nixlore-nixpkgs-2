From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Thu, 26 Sep 2024 10:10:29 +0000
Message-ID: <194714.rc1776773962@nixpkgs.nixlore.dev>
In-Reply-To: <194714.patch.48f5a950388c@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev> <194714.patch.48f5a950388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r1776773962
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factplusplus/package.nix b/pkgs/by-name/fa/factplusplus/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "factplusplus";
> +    rev = "Release-${version}";
> +    sha256 = "wzK1QJsNN0Q73NM+vjaE/vLuGf8J1Zu5ZPAkZNiKnME=";
> +  };
> +
> +  buildInputs = [ jdk ];
> +
> +  nativeBuiltInputs = [ cmake ];

Seeing how it built without this being correct, I'm wondering if it needs to be specified? Maybe it's included in stdenv already? I'm not too familiar with it.

```suggestion
  nativeBuildInputs = [ cmake ];
```
