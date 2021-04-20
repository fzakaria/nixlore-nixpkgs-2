From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Tue, 20 Apr 2021 12:51:55 +0000
Message-ID: <101071.rc616652957@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.b42a0e205d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r616652957
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -36,6 +36,7 @@ with lib;
>    security.virtualisation.flushL1DataCache = mkDefault "always";
>  
>    security.apparmor.enable = mkDefault true;
> +  security.apparmor.killUnconfinedConfinables = mkDefault true;

Doesn't the doc you added say this default to false?
