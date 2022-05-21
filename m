From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sat, 21 May 2022 18:41:51 +0000
Message-ID: <173799.rc878747840@nixpkgs.nixlore.dev>
In-Reply-To: <173799.rc878747568@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.rc878747568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878747840
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  cfg = config.services.stash;
> +  opt = options.services.stash;
> +
> +in {
> +
> +  options.services.stash = {
> +    enable = lib.mkEnableOption "Enable Stash service";

Furthermore, you have added `with lib;` in line 3. Thus, here and in the following lines, `lib` can be dropped.
