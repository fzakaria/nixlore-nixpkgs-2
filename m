From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boops: init at 1.4.0
Date: Sat, 29 May 2021 01:07:14 +0000
Message-ID: <123940.rc641868547@nixpkgs.nixlore.dev>
In-Reply-To: <123940.rc637412938@nixpkgs.nixlore.dev>
References: <123940@nixpkgs.nixlore.dev> <123940.rc637412938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123940#discussion_r641868547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/boops/default.nix b/pkgs/applications/audio/boops/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "BOops";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sjaehn";
> +    repo = pname;

Which is also not quite right because pname should match attr name except if wrapper or something similar is appended.
