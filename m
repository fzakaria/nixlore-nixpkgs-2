From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.47.5 -> 0.48.0
Date: Mon, 24 Oct 2022 11:52:56 +0000
Message-ID: <196304.c1288920919@nixpkgs.nixlore.dev>
In-Reply-To: <196304@nixpkgs.nixlore.dev>
References: <196304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196304#issuecomment-1288920919
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thanks for figuring that out.  I tested with your branch's module and everything works for me; thanks for that manual link.

No idea why this worked with the 47.5 module, but it does.  And maybe the ones that were succeeding for me on 48.0 before your fix were hitting the cache from 47.5...

All of the bugs you pointed out are pretty bad.  I'll look into improving it upstream. These are definitely not the first problems I've encountered in this vein.  48.0 is the first version where [the service exits 1 if binding to the configured port fails, instead of hanging around forever](https://github.com/navidrome/navidrome/pull/1638) 🌞.
