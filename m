From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Synology Drive Client: init at 2.0.4
Date: Tue, 18 May 2021 11:00:46 +0000
Message-ID: <123493.rc634271176@nixpkgs.nixlore.dev>
In-Reply-To: <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev> <123493.patch.d96cbea14554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493#discussion_r634271176
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, qt5
> +, autoPatchelfHook
> +, dpkg
> +, fetchurl
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "synology-drive-client";

this should be `pname`, `name` includes the version
