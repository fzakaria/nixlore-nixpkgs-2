From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 14:38:10 +0000
Message-ID: <158513.c1783029435@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#issuecomment-1783029435
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `passwdqc` is another option and seems popular with gentoo and altlinux but poettering seems to prefer pwquality (or at least that distros standardise)

https://github.com/systemd/systemd/issues/15055

https://github.com/systemd/systemd/pull/20425/files

https://github.com/systemd/systemd/pull/20425#pullrequestreview-727445199
https://github.com/systemd/systemd/issues/15055#issuecomment-606737767
