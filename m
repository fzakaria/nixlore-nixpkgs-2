From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Thu, 24 Dec 2020 10:28:27 +0000
Message-ID: <97553.rc548484268@nixpkgs.nixlore.dev>
In-Reply-To: <97553.rc548483619@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.rc548483619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548484268
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,204 @@
> [...]
> +    # The port that the MPD listens on and mpdscribble should try to
> +    # connect to.
> +    port = ${toString cfg.port}
> +
> +    ${endpoints}
> +  '';
> +
> +  cfgFile = "/run/mpdscribble/mpdscribble.conf";

On a second thought, I think this is handled via the `RuntimeDirectory` and `RuntimeDirectoryMode` right?
