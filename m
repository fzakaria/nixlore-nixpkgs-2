From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 09 Jan 2026 22:45:08 +0000
Message-ID: <160923.c3730829928@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3730829928
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I never implied the portal had to be a service. I'm concerned about the suggestion to pollute the entire systemd user session over one service, which itself is an impl detail.
> 
> Wait, does this actually make the PATH part of _all_ systemd user sessions? If that is the case, I can see your point.

... and in that case it would seem correct to forward PATH renamed and only exec the portal with its PATH set to that, or to modify it to otherwise search the other path (but I don't see the benefit of the latter thought).
