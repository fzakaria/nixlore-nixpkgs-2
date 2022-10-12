From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.6
Date: Wed, 12 Oct 2022 13:39:55 +0000
Message-ID: <192766.c1276191392@nixpkgs.nixlore.dev>
In-Reply-To: <192766@nixpkgs.nixlore.dev>
References: <192766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192766#issuecomment-1276191392
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The current (1.8.4) fwupd on nixos-unstable seems to be broken:~~ EDIT: seems to be fixed now :)

```
# fwupdmgr get-remotes
No remotes configured
```

Seems to be related to https://github.com/fwupd/fwupd/issues/1555 although we don't have ConfigurationDirectory set in the systemd unit. Does it work with your 1.8.5 build? 
Btw, meanwhile 1.8.6 has been released.
