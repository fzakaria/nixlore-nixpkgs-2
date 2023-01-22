From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Sun, 22 Jan 2023 18:58:55 +0000
Message-ID: <209733.rc1083524498@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1083383993@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1083383993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1083524498
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qdmr.nix b/nixos/modules/programs/qdmr.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  ###### interface
> +  options = {
> +    programs.qdmr = {
> +      enable = lib.mkEnableOption (lib.mdDoc ''
> +        Whether to configure system to use qdmr.
> +        To grant access to a user, it must be part of dialout group:
> +        `users.users.alice.extraGroups = [ "dialout" ];`"

I know that the wireshark module implements that, going to look at that later.
