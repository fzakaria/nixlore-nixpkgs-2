From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 08:52:08 +0000
Message-ID: <130105.rc669420448@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc669117211@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc669117211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669420448
X-GitHub-Login: maxhille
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

What do you mean by that? Is there something I should do?
