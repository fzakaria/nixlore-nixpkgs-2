From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpp: init at 10.0.26
Date: Tue, 05 Mar 2024 20:24:10 +0000
Message-ID: <259251.rc1513461045@nixpkgs.nixlore.dev>
In-Reply-To: <259251.patch.158ca8c4c879@nixpkgs.nixlore.dev>
References: <259251@nixpkgs.nixlore.dev> <259251.patch.158ca8c4c879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259251#discussion_r1513461045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpp/package.nix b/pkgs/by-name/dp/dpp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  buildInputs = [ zlib openssl libsodium libopus ];
> +
> +  meta = with lib; {
> +    description = "C++ Discord API Bot Library - D++ is Lightweight and scalable for small and huge bots!";

```suggestion
    description = "Lightweight and efficient library for Discord written in modern C++";
```

That's a better description
