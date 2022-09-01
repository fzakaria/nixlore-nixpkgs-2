From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 01 Sep 2022 20:29:20 +0000
Message-ID: <119132.rc961073377@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc780846525@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc780846525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r961073377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/js.nix b/pkgs/servers/mobilizon/js.nix
> @@ -1,29 +1,17 @@
> [...]
> -
>      patches = [
> -      # Due to the unsupported "resolution" parameter of "package.json"
> -      ./fix-yarn-lock.patch
> -      # I'm not sure why this doesn't work, but this is just the Vue config
> -      # setting a lower limit on memory usage, it should not affect the output
> -      ./fix-vue-config.patch
> +      ./set-interval.patch

Was this attempted?
