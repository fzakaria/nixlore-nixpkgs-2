From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Sat, 24 Apr 2021 16:00:22 +0000
Message-ID: <106465.rc619676604@nixpkgs.nixlore.dev>
In-Reply-To: <106465.rc619673304@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.rc619673304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r619676604
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
> @@ -0,0 +1,43 @@
> [...]
> +      serviceConfig = {
> +        Environment="\"LANG=en_US.utf8\"";
> +        Type="dbus";
> +        BusName="com.yuezk.qt.GPService";
> +        ExecStart=execStart;
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +    };

Sorry, I meant "passed on" as in "decided not to take".  The way I have it reads more clearly to me, so I exercised the dealer's choice and elected to leave it that way.
