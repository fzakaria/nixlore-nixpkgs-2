From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 10:31:48 +0000
Message-ID: <162484.rc947761595@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc936725324@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc936725324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r947761595
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  meta = {
> +    maintainers = with lib.maintainers; [ jappie ];
> +  };
> +
> +  options.services.keter = {
> +    enable = lib.mkEnableOption ''keter, a web app deployment manager.
> +        Note that this module only support loading of webapps:
> +        Keep an old app running and swap the ports when the new one is booted.

I deleted the extra indent, I didn't realize this was used in manpages, that's pretty cool.
