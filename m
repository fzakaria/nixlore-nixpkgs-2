From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Sun, 04 Apr 2021 19:48:10 +0000
Message-ID: <115422.rc606846034@nixpkgs.nixlore.dev>
In-Reply-To: <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r606846034
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shticker-book-unwritten/unwrapped.nix b/pkgs/games/shticker-book-unwritten/unwrapped.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "1lnhdr8mri1ns9lxj6aks4vs2v4fvg7mcriwzwj78inpi1l0xqk5";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +

```suggestion
```
