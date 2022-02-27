From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sun, 27 Feb 2022 20:46:19 +0000
Message-ID: <161838.rc815489675@nixpkgs.nixlore.dev>
In-Reply-To: <161838.rc815487194@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.rc815487194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r815489675
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -339,21 +340,23 @@ sub handleModifiedUnit {
>                  # If this unit is socket-activated, then stop the
>                  # socket unit(s) as well, and restart the
>                  # socket(s) instead of the service.
> -                my $socketActivated = 0;
> +                my $socket_activated = 0;

There is currently a mix between camel case (not yet refactored) and snake case (already refactored)
