From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/power-management: fix deadlock with post-resume.{target,service}
Date: Sat, 12 Nov 2022 09:44:00 +0000
Message-ID: <199352.c1312431967@nixpkgs.nixlore.dev>
In-Reply-To: <199352@nixpkgs.nixlore.dev>
References: <199352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199352#issuecomment-1312431967
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you have a point, although units are nice in some respects (logging, ordering etc.)

I think the logs also end up in the journal one way or the other. Note there's already some tooling in nixpkgs using this (Nvidia drivers)

> However it's too late to do such a breaking change for 22.11, isn't it? (notably I'm using it in nixos-hardware)

Do you think it'd be feasible to open a draft PR with the "proper fix"? We can then still see how complicated it is, and if we merge this approach here into 22.11, or the more long-term fix.
