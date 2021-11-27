From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow configuring root as the owner of acme certificate files
Date: Sat, 27 Nov 2021 01:40:59 +0000
Message-ID: <140709.c980483393@nixpkgs.nixlore.dev>
In-Reply-To: <140709@nixpkgs.nixlore.dev>
References: <140709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140709#issuecomment-980483393
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't create a solid argument against this other than that it is a lot of complexity to maintain.

Sure... but that's a **really** solid argument 😕 The module is overly complicated enough to a point where if you get hit by a truck I'm pretty sure the next update after that happens is going to break something. At this point we should really focus on simplifying the module instead of adding complication. It's not hard for users to write their own `systemd` service to do what they need our module doesn't fit their needs.

I'm not saying we definitely shouldn't accommodate this request, but we should think carefully what we gain vs what we lose if we do.
