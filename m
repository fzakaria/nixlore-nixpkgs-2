From: "gsnewmark" <gsnewmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes intermittently
Date: Mon, 16 Nov 2020 18:34:39 +0000
Message-ID: <98245.c728246996@nixpkgs.nixlore.dev>
In-Reply-To: <98245@nixpkgs.nixlore.dev>
References: <98245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98245#issuecomment-728246996
X-GitHub-Login: gsnewmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I experience similar crashes in both element and rambox. These are electron apps and they both crash on libgtk:

After my previous comment I've also noticed that other electron apps crash too, for instance skypeforlinux:

```
лис 16 10:42:22 hyperion kernel: skypeforlinux[30548]: segfault at 18 ip 00007fad30350460 sp 00007ffd7aff3838 error 4 in libgtk-3.so.0.2404.17[7fad3014c000+35b000]
```

and Discord

```
лис 11 22:13:31 hyperion kernel: .Discord-wrappe[6454]: segfault at 18 ip 00007f7c6892d460 sp 00007ffe75e82f58 error 4 in libgtk-3.so.0.2404.17[7f7c68729000+35b000]
```
