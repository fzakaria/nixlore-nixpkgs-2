From: "e-tho" <e-tho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qtct` is generally poorly supported by NixOS/HM
Date: Thu, 19 Oct 2023 23:44:13 +0000
Message-ID: <260696.c1771847660@nixpkgs.nixlore.dev>
In-Reply-To: <260696@nixpkgs.nixlore.dev>
References: <260696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260696#issuecomment-1771847660
X-GitHub-Login: e-tho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe pinentry-qt is not getting your config because it is a system service and you set qt5ct configuration only for your user?

I've set it for both NixOS and Home Manager, importing variables to systemd does not fix the issue there is something wrong with qt5ct at system level, please can you try to reproduce it by setting `gnupg.agent.pinentryFlavor = "qt";` and running a command such as `echo "test" | gpg --clearsign` to display pinentry
