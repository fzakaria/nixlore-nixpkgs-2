From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 09 Jan 2022 23:32:43 +0000
Message-ID: <119132.rc780846525@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r780846525
X-GitHub-Login: happysalada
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

did you try to submit the patch upstream ? Just in case they accept it so we don't need to patch anymore.
