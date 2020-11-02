From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 02 Nov 2020 18:00:24 +0000
Message-ID: <98299.c720632562@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-720632562
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add systemd-homed.service to upstreamSystemUnits in nixos/modules/system/boot/systemd.nix?
Not exactly sure how I would enable that unit if I include it in upstreamSystemUnits.

We can leave it our for now; and let people explicitly enable it with `systemd.additionalUpstreamSystemUnits`  

I wouldn't feel comfortable including the `homed` things by default as it probably needs some time to stabilize
