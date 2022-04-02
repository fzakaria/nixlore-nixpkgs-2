From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidmote: init at 3.0.6
Date: Sat, 02 Apr 2022 18:09:09 +0000
Message-ID: <160246.rc841103593@nixpkgs.nixlore.dev>
In-Reply-To: <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
References: <160246@nixpkgs.nixlore.dev> <160246.patch.ad605efb5fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160246#discussion_r841103593
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/droidmote/default.nix b/pkgs/tools/inputmethods/droidmote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "3.0.6";
> +
> +  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +
> +  sourceRoot = ".";

Is this really necessary? AFAIK this is the default.
