From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rebar3 release: add pname
Date: Wed, 07 Jul 2021 19:24:32 +0000
Message-ID: <129498.rc665647639@nixpkgs.nixlore.dev>
In-Reply-To: <129498.patch.b97a23cdd527@nixpkgs.nixlore.dev>
References: <129498@nixpkgs.nixlore.dev> <129498.patch.b97a23cdd527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129498#discussion_r665647639
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
> @@ -48,7 +49,7 @@ let
>      self: stdenv.mkDerivation (attrs // {
>  
>        name = "${name}-${version}";

if `pname` is provided I believe we can omit this
