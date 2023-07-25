From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Tue, 25 Jul 2023 08:53:29 +0000
Message-ID: <143732.c1649407129@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1649407129
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the Hydra jobsets is that they're a flat specification of things Hydra builds. AFAIK Hydra only needs the doubles? Adding tier information to the jobsets is superfluous and the tiers need more than just doubles. The documentation would also be more comfortably written against a stable API.

I'm not sure why lib is such a bad location for this information but I also don't care all that much where it goes. If there's an appropiate alternate location, I'm perfectly willing to refactor.

It seems like you're worried about bikeshedding platform tiers more than anything but that's already a thing. There officially *is* a tier list (even though almost unwritten at this point) and people already want to change the official tier of certain platforms. We should simply require RFCs or whatever due process is decided on for changes to this file.
