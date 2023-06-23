From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive.combine: expose licensing information of combined packages [v2]
Date: Fri, 23 Jun 2023 21:29:09 +0000
Message-ID: <238739.c1605000746@nixpkgs.nixlore.dev>
In-Reply-To: <238739@nixpkgs.nixlore.dev>
References: <238739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238739#issuecomment-1605000746
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think that we should at least add some licensensing information to the combined schemes `texlive.combined.scheme-{full,medium,infraonly,context,basic}`. These actually end up in the channel metadata and on search.nixos.org.

I suppose the proper solution is to expose the texlive packages for the world to see, which *might* happen before 23.11. Would that solve your issue?

In the meanwhile, I would support checking for 'unfree' and tagging the scheme free/unfree accordingly. If that is still slow, we can override the license on the default combined schemes, which are guaranteed to be free anyway; but we would be ready for tlcontrib and support local installations with non free packages (if they exist!).
