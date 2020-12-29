From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 15:50:39 +0000
Message-ID: <107878.rc549754141@nixpkgs.nixlore.dev>
In-Reply-To: <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev> <107878.patch.9a7a6d99fa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#discussion_r549754141
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/duckstation/default.nix b/pkgs/misc/emulators/duckstation/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "stenzek";
> +    repo = pname;
> +    rev = "f8dcfabc44ff8391b2d41eab2e883dc8f21a88b7";
> +    sha256 = "0v6w4di4yj1hbxpqqrcw8rbfjg18g9kla8mnb3b5zgv7i4dyzykw";
> +  };
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook qttools git ];
> +  buildInputs = [ SDL2 qtbase gtk3 pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake wrapQtAppsHook qttools ];

  buildInputs = [ SDL2 qtbase gtk3 pkg-config ];
```
