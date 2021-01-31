From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: enable security hardening flags
Date: Sun, 31 Jan 2021 17:12:52 +0000
Message-ID: <104091.c770415342@nixpkgs.nixlore.dev>
In-Reply-To: <104091@nixpkgs.nixlore.dev>
References: <104091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104091#issuecomment-770415342
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds OK for a Hydra jobset to me (and I can create it), but I suspect it will be easier to base the changes on master, even though they will ultimately be merged through staging.  The comparisons of build failures should be easier that way.

Force-pushing shouldn't be a problem, I think.  And all build results will be getting to cache.nixos.org. _BTW, the commit message doesn't seem to reflect all the changes anymore, but that's not urgent... overall it's just not so easy to directly see all that's changed._

Also note that if we're to include `aarch64-linux` and/or `x86_64-darwin`, each rebuild will be relatively expensive and take some time.

Comments?  (I didn't immediately create it because it's not clear if the changes should be based atop a different commit.)
