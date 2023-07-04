From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Tue, 04 Jul 2023 06:48:30 +0000
Message-ID: <241356.c1619614434@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1619614434
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify: `install-grub.pl` is not to blame here, since it is written in perl, and does not explicitly shell out to `rmdir`. Instead the error originates from the shell script that executes `install-grub.pl` I think.
