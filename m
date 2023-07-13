From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Thu, 13 Jul 2023 05:38:17 +0000
Message-ID: <233981.c1633578362@nixpkgs.nixlore.dev>
In-Reply-To: <233981@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#issuecomment-1633578362
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, I was confused why the Pantheon test passed while not systemd managed but later found it does not have `GNOME` in `XDG_CURRENT_DESKTOP` :woman_shrugging: 

So I think the [budgie test](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.budgie.x86_64-linux) should be failing with same reason, which has `Budgie:GNOME` as `XDG_CURRENT_DESKTOP` (cc @FedericoSchonborn)

Edit: #246743
