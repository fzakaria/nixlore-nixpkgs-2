From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.webexteamssdk: init at 1.6
Date: Thu, 08 Apr 2021 16:38:09 +0000
Message-ID: <118809.rc609890637@nixpkgs.nixlore.dev>
In-Reply-To: <118809.rc609660352@nixpkgs.nixlore.dev>
References: <118809@nixpkgs.nixlore.dev> <118809.rc609660352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118809#discussion_r609890637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -115,7 +115,7 @@
>      "circuit" = ps: with ps; [ ]; # missing inputs: circuit-webhook
>      "cisco_ios" = ps: with ps; [ pexpect ];
>      "cisco_mobility_express" = ps: with ps; [ ciscomobilityexpress ];
> -    "cisco_webex_teams" = ps: with ps; [ ]; # missing inputs: webexteamssdk
> +    "cisco_webex_teams" = ps: with ps; [ webexteamssdk ];

No.
