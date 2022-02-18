From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.5.15 -> 1.6.4
Date: Fri, 18 Feb 2022 14:18:07 +0000
Message-ID: <150402.c1044598004@nixpkgs.nixlore.dev>
In-Reply-To: <150402@nixpkgs.nixlore.dev>
References: <150402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150402#issuecomment-1044598004
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterwilli I just saw this PR after creating https://github.com/NixOS/nixpkgs/pull/160628

I took a different route to fix the issue by just replacing jffi not the whole jdk.

As for the openjfx issue I added version 17 to nixpkgs https://github.com/NixOS/nixpkgs/pull/155746 so the hack is no longer necessary.

Other than that I think we came to pretty much the same changes required to for 1.6.x  :wink: 

Do you mind if we close this MR? I can add you as an additional maintainer my MR if that is OK with you.
