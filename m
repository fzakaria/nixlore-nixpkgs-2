From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wifi-hotspot: init at 4.4.0
Date: Tue, 07 Sep 2021 09:32:54 +0000
Message-ID: <136973.c914151555@nixpkgs.nixlore.dev>
In-Reply-To: <136973@nixpkgs.nixlore.dev>
References: <136973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136973#issuecomment-914151555
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI program wihotspot depends on a running systemd service daemon `create_ap.service`. Is it possible to package this service file so one could start the daemon with:
```
systemctl start create_ap
```
Or should I also add a service module so one could enable it with `services.create_ap.enable = true`?
