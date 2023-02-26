From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{polkit,systemd-coredump}: guard static gid behind state version
Date: Sun, 26 Feb 2023 03:08:46 +0000
Message-ID: <217785.c1445257124@nixpkgs.nixlore.dev>
In-Reply-To: <217785@nixpkgs.nixlore.dev>
References: <217785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217785#issuecomment-1445257124
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also note that this does not _fix_ the problem of warnings appearing

It does fix the issue of warning appearing without user intervention. If a user deliberately bump the stateVersion, it means he/she is willing to do any resulting manual migration, and the warning is a reminder for that. 

> ioo neither this nor the preceding PR should've been merged in the absence of strong reasons why a globally reserved gid for these is _required_

I raised the same concern in https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1439999849.
