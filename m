From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Thu, 13 Jul 2023 05:28:24 +0000
Message-ID: <233981.c1633570096@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1633570096
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, in GNOME Flashback (XDG_CURRENT_DESKTOP=GNOME-Flashback:GNOME), it does not appear to be the case:

It looks like nixosTests.gnome-flashback is [now failing](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.gnome-flashback.x86_64-linux) :eyes:
