From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd device-timeout settings are not congruent
Date: Wed, 27 Jan 2021 18:01:00 +0000
Message-ID: <110916.c768467172@nixpkgs.nixlore.dev>
In-Reply-To: <110916@nixpkgs.nixlore.dev>
References: <110916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110916#issuecomment-768467172
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 on non-NixOS, how do you signal systemd you updated `/etc/fstab`?

@flokli [systemd.generator](https://www.freedesktop.org/software/systemd/man/systemd.generator.html) suggests

> After editing `/etc/fstab`, the user should invoke `systemctl daemon-reload`. This will re-run all generators and cause systemd to reload units from disk.
