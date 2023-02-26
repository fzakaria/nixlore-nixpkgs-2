From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{polkit,systemd-coredump}: guard static gid behind state version
Date: Sun, 26 Feb 2023 03:12:48 +0000
Message-ID: <217785.c1445257519@nixpkgs.nixlore.dev>
In-Reply-To: <217785@nixpkgs.nixlore.dev>
References: <217785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217785#issuecomment-1445257519
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does fix the issue of warning appearing without user intervention. If a user deliberately bump the stateVersion, it means he/she is willing to do any resulting manual migration, and the warning is a reminder for that.

on one hand: yes, full agreement on that from our side. on the other hand: this change is absolutely unnecessary except for aesthetic reasons, which are the worst reasons to force people to change ids of system users/groups. but eh, whatever. they changed stateVersion, right? :shrug:
