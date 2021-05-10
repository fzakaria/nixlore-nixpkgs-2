From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 10:04:32 +0000
Message-ID: <122439.rc629232350@nixpkgs.nixlore.dev>
In-Reply-To: <122439.patch.169b3e3a999e@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev> <122439.patch.169b3e3a999e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#discussion_r629232350
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -170,7 +170,7 @@ let
>      else if k == "ServerTransportPlugin" then
>        optionalString (v.transports != []) "${concatStringsSep "," v.transports} exec ${v.exec}"
>      else if k == "HidServAuth" then
> -      concatMapStringsSep "\n${k} " (settings: settings.onion + " " settings.auth) v

@ju1m, PTAL.
