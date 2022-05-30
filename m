From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Mon, 30 May 2022 15:39:03 +0000
Message-ID: <175341.rc884945029@nixpkgs.nixlore.dev>
In-Reply-To: <175341.patch.79694913446a@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev> <175341.patch.79694913446a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#discussion_r884945029
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/all.nix b/lib/systems/all.nix
> @@ -0,0 +1,336 @@
> +# These can be passed to nixpkgs as either the `localSystem` or

You need to add this to `lib/systems/default.nix` ([here](https://github.com/nixos/nixpkgs/blob/d0c5f0c0b8063901b1067c7333ddf91280816cdf/lib/systems/default.nix#L9)). It doesn't seem to do any magic
