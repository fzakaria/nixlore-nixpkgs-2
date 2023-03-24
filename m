From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Fri, 24 Mar 2023 20:22:35 +0000
Message-ID: <222939.rc1148019632@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1148017659@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1148017659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148019632
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      The bot by default includes support for bans, redactions, anti-spam,
> +      server ACLs, room directory changes, room alias transfers, account
> +      deactivation, room shutdown, and more.
> +
> +      A Synapse module is also available to apply the same rulesets the bot
> +      uses across an entire homeserver.
> +    '';
> +    license = licenses.asl20;

How would I apply this license in Nix? It doesn't look like it's defined in licenses.nix?
