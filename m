From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yubikeys not detected by default in KeePassXC 2.6.3
Date: Wed, 21 Apr 2021 13:22:09 +0000
Message-ID: <119984.c824056811@nixpkgs.nixlore.dev>
In-Reply-To: <119984@nixpkgs.nixlore.dev>
References: <119984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119984#issuecomment-824056811
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still I think the issue is not necessarily invalid. You could still implement a NixOS option `services.keepassxc.enable` and/or `services.keepassxc.yubikey`, where the first installs a systemd service with keepassxc, and the second enables the corresponding udev rule.
