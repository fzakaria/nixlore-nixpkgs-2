From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Tue, 08 Nov 2022 11:29:51 +0000
Message-ID: <198721.rc1016495601@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1016495601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  version = "2.8.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/LLNL/Caliper/archive/v${version}.tar.gz";
> +    sha256 = "17807b364b5ac4b05997ead41bd173e773f9a26ff573ff2fe61e0e70eab496e4";
> +  };
> +
> +  meta = with lib; {

meta always must be last.
