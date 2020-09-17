From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Thu, 17 Sep 2020 08:23:48 +0000
Message-ID: <97658.c694079269@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-694079269
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm in favor of porting this to `20.09` since systemd-246` has a bug where my network doesn't get up again after a suspend (https://github.com/systemd/systemd/issues/16696).

Didn't read the full release-notes yet, but there are probably more things fixed :) 

EDIT: oops should've read the full thread, it seems to be on staging for 20.09 already, sorry :)
