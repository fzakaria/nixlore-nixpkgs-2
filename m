From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitlbee: added bitlbee to bitlbee group
Date: Tue, 28 Sep 2021 19:04:44 +0000
Message-ID: <139765.rc717881847@nixpkgs.nixlore.dev>
In-Reply-To: <139765.rc717756366@nixpkgs.nixlore.dev>
References: <139765@nixpkgs.nixlore.dev> <139765.rc717756366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139765#discussion_r717881847
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitlbee.nix b/nixos/modules/services/networking/bitlbee.nix
> @@ -171,6 +171,7 @@ in
>          description = "BitlBee user";
>          home = "/var/lib/bitlbee";
>          createHome = true;

@lheckemann && @rnhmjoj I think this is a perfect fit for this.
Unsure if this will break existing setups, but I will try `DynamicUser` when I get the time to do so.

Anyone else using Bitlbee feel free to do so as well!
