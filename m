From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 13:14:08 +0000
Message-ID: <225735.rc1162800295@nixpkgs.nixlore.dev>
In-Reply-To: <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1162800295
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix b/pkgs/tools/typesetting/soupault/camomile-2_0_0.nix
> @@ -0,0 +1,31 @@
> [...]
> +  inherit pname version;
> +
> +  duneVersion = "3";
> +
> +  src = builtins.fetchTarball {
> +    url = "https://github.com/savonet/Camomile/archive/refs/tags/v${version}.tar.gz";
> +    sha256 = "1br1as5xb8w0jds7yi23546nrf6sag8gkzkv5avkdlf3agwmfj8y";
> +  };

Please use `fetchFromGitHub` instead.
