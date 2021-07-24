From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s9fes: init at 20181205
Date: Sat, 24 Jul 2021 16:55:18 +0000
Message-ID: <131338.rc676021339@nixpkgs.nixlore.dev>
In-Reply-To: <131338.patch.a29e03164324@nixpkgs.nixlore.dev>
References: <131338@nixpkgs.nixlore.dev> <131338.patch.a29e03164324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131338#discussion_r676021339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/s9fes/default.nix b/pkgs/development/interpreters/s9fes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "s9fes";
> +  version = "20181205";
> +
> +  src = fetchurl {
> +    url = "http://www.t3x.org/s9fes/s9fes-${version}.tgz";

```suggestion
     url = "https://www.t3x.org/s9fes/s9fes-${version}.tgz";
``
