From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonixd: init at 0.14.0
Date: Sun, 10 Apr 2022 10:54:56 +0000
Message-ID: <148714.rc846759869@nixpkgs.nixlore.dev>
In-Reply-To: <148714.patch.b2116b65610d@nixpkgs.nixlore.dev>
References: <148714@nixpkgs.nixlore.dev> <148714.patch.b2116b65610d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148714#discussion_r846759869
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonixd/default.nix b/pkgs/applications/audio/sonixd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchurl
> +, appimageTools
> +}:
> +
> +let
> +  pname = "sonixd";
> +  version = "0.14.0";
> +  name = "sonixd-${version}";

possible to get rid of `name`?
