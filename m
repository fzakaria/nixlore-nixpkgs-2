From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: create options for smaller derivation
Date: Wed, 30 Sep 2020 15:13:23 +0000
Message-ID: <98998.c701455739@nixpkgs.nixlore.dev>
In-Reply-To: <98998@nixpkgs.nixlore.dev>
References: <98998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98998#issuecomment-701455739
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd propose to have that line look like this:
```
 udev = systemd; # TODO: change to systemdMinimal
```

So this shouldn't cause any breakage, and we have `systemdMinimal` available for other tasks.

> I can change that. But bigger changes have to wait a little. (School takes much time currently)

No worries!
