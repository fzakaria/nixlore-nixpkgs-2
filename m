From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Sun, 05 Sep 2021 13:24:57 +0000
Message-ID: <134965.rc702425074@nixpkgs.nixlore.dev>
In-Reply-To: <134965.rc702350522@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.rc702350522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r702425074
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, stdenv
> +, fetchFromGitLab
> +, cmake
> +

Used it to separate `native/buildInputs` from Nix's functions/lib. Should've put cmake after the line or removed the line entirely.
