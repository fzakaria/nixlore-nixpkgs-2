From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwaku: init at 0.16.0
Date: Sun, 30 Apr 2023 00:18:37 +0000
Message-ID: <193679.rc1181144368@nixpkgs.nixlore.dev>
In-Reply-To: <193679.rc1153357905@nixpkgs.nixlore.dev>
References: <193679@nixpkgs.nixlore.dev> <193679.rc1153357905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193679#discussion_r1181144368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nwaku/default.nix b/pkgs/tools/security/nwaku/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +assert nim.version == "1.6.12";
> +
> +stdenv.mkDerivation rec {
> +  pname = "nwaku";
> +  version = "0.16.0";
> +  commit = "03f0de36";
> +  name = "${pname}-${version}-${commit}";

The contributing guide should mention how pname and version and name should be handled and we normally don't write commit hashes into name/version if we are using a release tag.
