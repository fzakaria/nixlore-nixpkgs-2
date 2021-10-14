From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16.3 -> 1.16.5
Date: Thu, 14 Oct 2021 14:01:21 +0000
Message-ID: <139808.rc729014902@nixpkgs.nixlore.dev>
In-Reply-To: <139808.patch.40726812071e@nixpkgs.nixlore.dev>
References: <139808@nixpkgs.nixlore.dev> <139808.patch.40726812071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139808#discussion_r729014902
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/automake/automake-1.16.x.nix b/pkgs/development/tools/misc/automake/automake-1.16.x.nix
> @@ -3,13 +3,25 @@
>  stdenv.mkDerivation rec {
>    # When updating, beware of https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-896614165

Please remove this comment, which is specifically about 1.16.4.
