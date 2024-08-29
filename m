From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Thu, 29 Aug 2024 09:51:42 +0000
Message-ID: <260754.c2317194308@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2317194308
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have a few questions:

First, has anyone tried https://github.com/nix-community/raspberry-pi-nix with the rpi5 kernel that is now in nixpkgs and built by hydra? https://github.com/NixOS/nixos-hardware/pull/927 If it works, does it mean that I don't need to rely on cachix anymore?

Then, the wiki mentions that the recommended option is rather to use EDK2 (that seems to default to ACPI mode) + the rpi5 kernel that is in nixpkgs. But my understanding (shared by @K900 in a matrix discussion) is that this solution cannot work since the rpi5 kernel expect devices to be served in a device tree mode… So is the wiki missing a step to enable DT mode here?

Finally, I find it quite hard to know which option to choose from in the wiki, can one compare them in term of:
1. hardware support
2. build time
3. active support (I guess it is better to limit external dependencies that may be unmaintained)

Pinging @malteneuss @leo60228 since it seems like you contributed to the wiki.
