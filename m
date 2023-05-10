From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 14:28:53 +0000
Message-ID: <225877.rc1189998725@nixpkgs.nixlore.dev>
In-Reply-To: <225877.rc1183703967@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.rc1183703967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1189998725
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -34,17 +34,21 @@ Keep an old app running and swap the ports when the new one is booted.
>            host = "*4";

keter 2.1 will no longer log properly with the current nixpkgs module. These change will make the logs behave properly by relying on the newly created stderr features (which just dropped the NIH solution and uses well maintained libraries).
