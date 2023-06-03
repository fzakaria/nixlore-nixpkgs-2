From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Sat, 03 Jun 2023 12:21:27 +0000
Message-ID: <234463.c1574908473@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463#issuecomment-1574908473
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*UPD*: I changed this pull request to `withSystemd` because of:

```
>> ./popularity-contest.sh systemd
support systemd: 64
with systemd: 84
enable systemd: 30
```

I still maintain that we are better off to start on per-feature basis.
