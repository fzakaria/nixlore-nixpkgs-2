From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 08 Aug 2021 22:56:18 +0000
Message-ID: <120571.c894867779@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-894867779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How can I rewrite this to work, when `${cfg.user}` is null?
> 
> Use `lib.getAttrByPath`.

That part is still unresolved. Looking into it now.

Meh, the whole activation script likely needs to be moved into a scope, where the StateDirectory is already available.

That sounds like a *tomorrow*-job.
