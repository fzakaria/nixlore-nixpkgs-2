From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.05] (KDE Plasma) Network connections page just doesn't open
Date: Thu, 15 Jul 2021 08:29:35 +0000
Message-ID: <125545.c880504093@nixpkgs.nixlore.dev>
In-Reply-To: <125545@nixpkgs.nixlore.dev>
References: <125545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125545#issuecomment-880504093
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have the same issue and it occurs even when going to `System Settings > Network > Connections`. If I run `kcmshell5 kcm_networkmanagement` I get a segfault:
```
[1]    213234 segmentation fault (core dumped)  kcmshell5 kcm_networkmanagement
```
