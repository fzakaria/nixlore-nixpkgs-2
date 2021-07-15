From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Thu, 15 Jul 2021 20:07:35 +0000
Message-ID: <130105.rc670771420@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc669117211@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc669117211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r670771420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    name = "aether-tarball.tar.gz";
> +  };
> +
> +  dontWrapGApps = true;
> +
> +  nativeBuildInputs = [
> +    alsa-lib
> +    autoPatchelfHook

Yeah and almost everything else is buildInputs.
