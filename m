From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: fix input tarball non-reproducibility
Date: Fri, 06 May 2022 16:29:50 +0000
Message-ID: <171832.c1119793442@nixpkgs.nixlore.dev>
In-Reply-To: <171832@nixpkgs.nixlore.dev>
References: <171832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171832#issuecomment-1119793442
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be that I messed things up with the hash.

I'm still investigating, but ofborg was fine with that hash according to the logs, and it doesn't match any other version I can find still published.

> Can we please tell upstream that's not okay?

I'll file an issue when I've confirmed it's on their side. I suggest not blocking on this so staging-next can get greener faster? :)
