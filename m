From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Wed, 19 Apr 2023 10:11:40 +0000
Message-ID: <226666.rc1171126908@nixpkgs.nixlore.dev>
In-Reply-To: <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev> <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#discussion_r1171126908
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
> @@ -34,6 +24,5 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2;

Unrelated but could you fix the license? It should be either -Only or -Plus.
