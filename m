From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: Fix build on non-Linux
Date: Thu, 20 Jul 2023 19:06:37 +0000
Message-ID: <244371.c1644452456@nixpkgs.nixlore.dev>
In-Reply-To: <244371@nixpkgs.nixlore.dev>
References: <244371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244371#issuecomment-1644452456
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you do .mount on a non Linux system it'll fail eval
> 
> Sure, but systemd is `meta.platforms = platforms.linux` already, so isn’t it going to fail eval on non-Linux either way?

Hmm yeah true, but the ofborg eval was failing with a systemd issue.
