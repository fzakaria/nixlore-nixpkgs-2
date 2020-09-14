From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuPG: add scdaemon shared access patch
Date: Mon, 14 Sep 2020 15:54:03 +0000
Message-ID: <97951.c692149226@nixpkgs.nixlore.dev>
In-Reply-To: <97951@nixpkgs.nixlore.dev>
References: <97951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97951#issuecomment-692149226
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uosis How is this added feature supposed to be used? The [Arch wiki](https://wiki.archlinux.org/index.php/GnuPG#Shared_access_with_pcscd) says

> After patching your `scdaemon` you can enable shared access by modifying your `scdaemon.conf` file and adding `shared-access` line end of it.

Should there also be a NixOS setting to enable that easily?
