From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Fri, 09 Jun 2023 14:08:13 +0000
Message-ID: <234034.c1584638196@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1584638196
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can also profit form the changes as they are. And indeed they are materially _improving_ the status quo (and thus according to all all code review guides should be merged ;) ). However if you want to go for perfection (`bootMethod`) straight away and avoid the `mkRemovedOptionModule` indirection, I can offer my time. I think I can throw something together (without netbooting) relatively quickly.

Doing the changes slowly and refactoring is easier for me, we can go for `bootMethod` when we close all the inflight PRs around QEMU fixes IMHO. :P
