From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: 252.5 -> 253
Date: Tue, 21 Feb 2023 14:37:00 +0000
Message-ID: <216826.c1438598379@nixpkgs.nixlore.dev>
In-Reply-To: <216826@nixpkgs.nixlore.dev>
References: <216826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216826#issuecomment-1438598379
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retriggering `udev` rules will need wider testing. E.g. `lvm` might run into weird issues  that we might need to test thoroughly.   Would an alternative be adding a Release note that people should do a `nixes-rebuild boot` instead of `nixes-rebuild switch` if they rely on the implicit `boot.mount` unit instead of `/etc/fstab` ?
