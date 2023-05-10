From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/harmonia: adjust module and test to upstream, harmonia: 0.6.3 -> 0.6.4
Date: Wed, 10 May 2023 19:23:35 +0000
Message-ID: <231113.rc1190311598@nixpkgs.nixlore.dev>
In-Reply-To: <231113.patch.7ecf20b49063@nixpkgs.nixlore.dev>
References: <231113@nixpkgs.nixlore.dev> <231113.patch.7ecf20b49063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231113#discussion_r1190311598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -74,8 +72,6 @@ in
>          ProtectProc = "invisible";
>          RestrictNamespaces = true;
>          SystemCallArchitectures = "native";
> -
> -        PrivateNetwork = false;

I would like to keep this to acknowledge that I know about this option but explicitly decided against.
