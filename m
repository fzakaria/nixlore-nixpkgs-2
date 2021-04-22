From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Thu, 22 Apr 2021 17:17:59 +0000
Message-ID: <120010.rc618597850@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc617130200@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc617130200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r618597850
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,299 @@
> [...]
> +    settings = mkOption {
> +      default = {};
> +      type = types.submodule {
> +
> +        options = {
> +          saved_state = mkOption {
> +            default = "/run/sozu/state.json";
> +            type = types.str;

Is this still a concern I am missing the point of, or can I resolve this?
