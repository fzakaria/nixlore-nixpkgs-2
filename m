From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter vendorHashes are nondeterministic
Date: Wed, 12 Apr 2023 19:10:37 +0000
Message-ID: <211606.c1505790862@nixpkgs.nixlore.dev>
In-Reply-To: <211606@nixpkgs.nixlore.dev>
References: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1505790862
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what you are saying.

How would you tell pub where to find those dependencies?

The issue isn't that pub cannot download git packages, its a FOD, but that 
- it tries to check out the git repos of dependencies,
- therefore .git needs to be kept
- the structure of .git isn't deterministic

Or do you also mean patching out these deps, just this as a convenience frontend?
