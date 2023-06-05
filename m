From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Mon, 05 Jun 2023 09:36:59 +0000
Message-ID: <216889.c1576463440@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#issuecomment-1576463440
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @RaitoBezarius I appear to be lacking context.
> 
> > but maybe it should be made more explicit that the Community Edition does not easily allow restricting access to their project compilation folder on the disk, meaning each Overleaf user has basically the same system permissions as the systemd unit user.
> 
> Overleaf in CE enables each user to read anything in the scope of the systemd unit, e.g. any user could potentially read another user's data.

Not really a vulnerability, it just makes it a public instance and everyone should be made aware what that means.
