From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add bitbox02
Date: Sat, 30 May 2020 12:50:06 +0000
Message-ID: <89119.rc432839181@nixpkgs.nixlore.dev>
In-Reply-To: <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev> <89119.patch.d704e893c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119#discussion_r432839181
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitbox02/default.nix b/pkgs/development/python-modules/bitbox02/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, hidapi
> +, noiseprotocol
> +, protobuf
> +, ecdsa
> +, semver
> +, typing-extensions
> +, base58
> +, lib

Drop `lib`, it is not used anywhere.
