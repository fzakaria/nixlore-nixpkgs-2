From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: provision a systemd-coredump user
Date: Thu, 29 Jul 2021 14:50:52 +0000
Message-ID: <131948.c889211920@nixpkgs.nixlore.dev>
In-Reply-To: <131948@nixpkgs.nixlore.dev>
References: <131948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131948#issuecomment-889211920
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Will this not create files owned by nogroup?
> 
> Which files and where?

I don't know, but systemd-coredump(8) documents that `It may also save the core dump for later processing.` I'm worried that those files will be owned by group `nogroup`.
