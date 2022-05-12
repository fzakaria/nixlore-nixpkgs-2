From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: boot.loader.systemd-boot.mirroredBoots
Date: Thu, 12 May 2022 08:27:12 +0000
Message-ID: <152155.c1124683974@nixpkgs.nixlore.dev>
In-Reply-To: <152155@nixpkgs.nixlore.dev>
References: <152155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152155#issuecomment-1124683974
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] I just manually rsync /boot to /boot2 after every configuration change

You _can_ convert /boot to mdadm raid after the initial install, look for "The hoops are" in https://lists.freedesktop.org/archives/systemd-devel/2017-December/039962.html. But it's not supported (and I stopped doing it).

UPDATE: A useful thread about mdadm mirror raid for /boot / ESP (and the dangers of doing it): https://github.com/systemd/systemd/issues/12468
