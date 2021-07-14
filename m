From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 12:31:04 +0000
Message-ID: <130105.rc669570477@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc669117211@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc669117211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669570477
X-GitHub-Login: roberth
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

I think he just means `autoPatchelfHook` is in the right place. I agree.
