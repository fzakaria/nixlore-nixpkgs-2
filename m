From: "PlushBeaver" <PlushBeaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.98 -> 0.99
Date: Mon, 22 Feb 2021 21:09:38 +0000
Message-ID: <113905.c783676225@nixpkgs.nixlore.dev>
In-Reply-To: <113905@nixpkgs.nixlore.dev>
References: <113905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113905#issuecomment-783676225
X-GitHub-Login: PlushBeaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Looks like an upstream bug, [sent them an MR](https://gitlab.gnome.org/GNOME/msitools/-/merge_requests/36). 

I'd be satisfied with 0.98 → 0.99 as it fixes the bug I'm hitting. Upstream moved to Meson just in 0.101, so let's wait until they stabilize, then update if need be. Adding myself as a maintainer as I'm going to watch this. Re: nixpkgs-review suggestions on licenses, 0.101 has moved to GPL2+ and LGPL2.1+, but 0.99 hasn't.
