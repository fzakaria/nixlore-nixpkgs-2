From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keter: 2.0 -> 2.1
Date: Wed, 10 May 2023 23:49:56 +0000
Message-ID: <225877.rc1190482703@nixpkgs.nixlore.dev>
In-Reply-To: <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
References: <225877@nixpkgs.nixlore.dev> <225877.patch.45539f85522d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225877#discussion_r1190482703
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -34,6 +34,9 @@ Keep an old app running and swap the ports when the new one is booted.
>            host = "*4";

L29: `globalKeterConfig` -> `settings` perhaps? And why is it `keterPackage` and `keterRoot` also? This is `services.keter.*`; keter is implied.
