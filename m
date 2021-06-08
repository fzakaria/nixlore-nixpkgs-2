From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3-dmenu-desktop no longer works
Date: Tue, 08 Jun 2021 20:56:14 +0000
Message-ID: <110852.c857136963@nixpkgs.nixlore.dev>
In-Reply-To: <110852@nixpkgs.nixlore.dev>
References: <110852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110852#issuecomment-857136963
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just upgraded to NixOS 21.05 and I've encountered this issue as well. Launching in the console gives:

```
/run/current-system/sw/share/applications/mendeleydesktop.desktop is encountered a second time at /nix/store/07j6d0lr6p1gjxi2qhf6wn88nl81x5jj-perl-5.32.1/lib/perl5/5.32.1/File/Find.pm line 79.
```

@obadz Did you find a workaround? Did you test the other versions mentioned in https://github.com/i3/i3/pull/4013#issuecomment-768349001?
