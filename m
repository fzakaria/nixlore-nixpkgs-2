From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: add Apple Intel support
Date: Wed, 23 Feb 2022 09:40:36 +0000
Message-ID: <160531.rc812709243@nixpkgs.nixlore.dev>
In-Reply-To: <160531.patch.643e98fad43a@nixpkgs.nixlore.dev>
References: <160531@nixpkgs.nixlore.dev> <160531.patch.643e98fad43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160531#discussion_r812709243
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/darwin.nix b/pkgs/tools/security/keybase/darwin.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "5.9.2";
> +  versionSuffix = "20220131223535%2Ba25f15e42b";
> +  fileName = "Keybase-${version}-${versionSuffix}.dmg";
> +in
> +  stdenv.mkDerivation {
> +    inherit pname version;
> +
> +    src = builtins.fetchurl {

Replace this with `fetchurl`. See https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810170110
