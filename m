From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Fri, 20 Jan 2023 14:38:30 +0000
Message-ID: <210666.rc1082626961@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.693ec9880f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1082626961
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,238 @@
> [...]
> +        default = null;
> +        type = nullOr (enum [
> +          "ActiveCalendarEvent"
> +          "ActiveConnection"
> +          "ExternalCommand"
> +          "JsonPath"
> +          "Kodi"
> +          "KodiIdleTime"

does kodi also confer a needed dependency like smb does? (same for mpd and xidletime, xpath sounds like it could use python builtin libs. not sure about others.)
