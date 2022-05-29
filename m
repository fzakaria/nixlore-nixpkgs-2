From: "jackinloadup" <jackinloadup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Sun, 29 May 2022 17:07:23 +0000
Message-ID: <151082.c1140488367@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-1140488367
X-GitHub-Login: jackinloadup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same issue as @ElvishJerricco but either I don't understand the proposed solution or it only works within nixpkgs. A related issue https://github.com/NixOS/nixpkgs/issues/59219 proposes a similar solution but is impure with `<nixpkgs>`. Is this import required by design? It seems like this file should already be imported at  https://github.com/NixOS/nixpkgs/blob/55c742cabea5b6290da8b9ffbc5ac26cf4741f76/nixos/modules/virtualisation/build-vm.nix#L8-L10 as part of  `nixos-rebuild build-vm`.

I could be misunderstanding as I'm still a nix beginner. My goal is to test my nixosConfigurations locally while tweaking them so I don't need to be near the target machine to see changes to the boot process.
