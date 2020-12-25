From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Fri, 25 Dec 2020 17:23:56 +0000
Message-ID: <97553.rc548894996@nixpkgs.nixlore.dev>
In-Reply-To: <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548894996
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,193 @@
> [...]
> +
> +    # How often should mpdscribble save the journal file? [seconds]
> +    journal_interval = ${toString cfg.journalInterval}
> +
> +    # The host running MPD, possibly protected by a password
> +    # ([PASSWORD@]HOSTNAME).
> +    host = ${(optionalString (cfg.passwordFile != null) "{{MPD_PASSWORD}}@") + cfg.host}
> +    }

Typo.
