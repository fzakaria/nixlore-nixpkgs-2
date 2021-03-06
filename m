From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Jumpdrive
Date: Sat, 06 Mar 2021 20:13:13 +0000
Message-ID: <115254.c792044793@nixpkgs.nixlore.dev>
In-Reply-To: <115254@nixpkgs.nixlore.dev>
References: <115254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115254#issuecomment-792044793
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and if we're talking Librem 5 or Pinetab...

Making it work for the Librem 5 should be trivial enough, once there is a Mobile NixOS port for the Librem 5. Which, I don't have it planned personally, I can help someone with the device to do it. Since it's a mainline-ish u-boot based target, it should be trivial to go about 90% of the way.

The Pinetab is basically a big Pinephone without the modem, so porting Mobile NixOS to the Pinetab should be trivial enough, and the required changes to make it work for the Pinetab would be the same for the Pinephone

If we're talking other targets, well, Jumpdrive does not support them! But Target Disk Mode already supports (as in verified to work well) RK3399 chromeos-based devices, the pinebook pro (out of tree), and could be made to work with Android devices with planned upcoming features (it's dangerous to use as-is on Android devices).
