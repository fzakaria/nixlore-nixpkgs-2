From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openloco: init at 23.02
Date: Wed, 22 Feb 2023 01:19:19 +0000
Message-ID: <217559.rc1113728647@nixpkgs.nixlore.dev>
In-Reply-To: <217559.patch.0f74c6432279@nixpkgs.nixlore.dev>
References: <217559@nixpkgs.nixlore.dev> <217559.patch.0f74c6432279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217559#discussion_r1113728647
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/span-lite/default.nix b/pkgs/development/libraries/span-lite/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  nativeBuildInputs = [cmake];
> +
> +  meta = with lib; {
> +    description = "A C++20-like span for C++98, C++11 and later in a single-file header-only library ";
> +    homepage = "https://github.com/martinmoene/span-lite";
> +    license = licenses.bsd1;
> +    maintainers = with maintainers; [ icewind1991 ];
> +  };

```suggestion
  meta = {
    description = "A C++20-like span for C++98, C++11 and later in a single-file header-only library";
    homepage = "https://github.com/martinmoene/span-lite";
    license = lib.licenses.bsd1;
    maintainers = with lib.maintainers; [ icewind1991 ];
  };
```
