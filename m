From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.moto: disable failing tests after werkzeug update
Date: Tue, 30 Aug 2022 15:38:23 +0000
Message-ID: <188962.c1231837981@nixpkgs.nixlore.dev>
In-Reply-To: <188962@nixpkgs.nixlore.dev>
References: <188962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188962#issuecomment-1231837981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really because then we need to downgrade at least flask https://github.com/pallets/flask/blob/2.2.2/setup.py#L7 and probably more pallets projects and fixup flask plugins which already upgraded. Just dependency hell.

I couldn't figure out which commit or change causes this. Maybe we can do that and just revert that part?

> My reading of the upstream issue is that it's not a problem just in tests but in actual functionality.

Since it is only a testing framework and never used in production packages I could live with that.
