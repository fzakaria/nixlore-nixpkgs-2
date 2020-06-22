From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] systemd: apply patch for CVE-2020-13776
Date: Mon, 22 Jun 2020 10:52:03 +0000
Message-ID: <91048.c647441284@nixpkgs.nixlore.dev>
In-Reply-To: <91048@nixpkgs.nixlore.dev>
References: <91048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91048#issuecomment-647441284
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Debian, Fedora and Archlinux are targeting github/systemd/systemd-stable.

> This repo is supposed to contain the necessary backports for 245.x.
> 
> This particular CVE hasn't been backported to systemd-stable though. Debian, Fedora and Arch are still subject to CVE-2020-13776.

Thanks for the digging! I'll poke upstream to do a new point release.

Edit: done at https://github.com/systemd/systemd-stable/issues/70
