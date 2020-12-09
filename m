From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 09 Dec 2020 00:51:24 +0000
Message-ID: <105739.rc538920329@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc535166155@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc535166155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r538920329
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,129 @@
> [...]
> +      systemPackages = [ cfg.package ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${dataDir}' - nomad nomad - -"
> +    ];
> +
> +    systemd.services.nomad = {

Just pushed a change that tries to bring it inline with the upstream unit, thanks for reminding me of it!
