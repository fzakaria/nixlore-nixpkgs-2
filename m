From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wpa_supplicant] Missing dbus dependency in service file...?
Date: Wed, 22 Sep 2021 12:10:46 +0000
Message-ID: <138900.c924870126@nixpkgs.nixlore.dev>
In-Reply-To: <138900@nixpkgs.nixlore.dev>
References: <138900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138900#issuecomment-924870126
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`journalctl -u wpa_supplicant` in all test group are `-- No entries --`.
`systemctl status wpa_supplicant` in all test group are `Loaded, inactive (dead)`.

That's really confused... What can I do next...?
BTW, I import `nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix` to build img,
I guess it break the network.wireless module.......?
