From: "owen-d" <owen-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 07 Sep 2021 00:14:02 +0000
Message-ID: <124308.c913907531@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-913907531
X-GitHub-Login: owen-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, @jbalme, unless I've done so accidentally.

```
$ which steam
/home/owen/.nix-profile/bin/steam
$ ls -l `which steam`
lrwxrwxrwx 1 root root 59 Dec 31  1969 /home/owen/.nix-profile/bin/steam -> /nix/store/iz036s6i1mc0qxclcgr93harqp5swfy2-steam/bin/steam
```
