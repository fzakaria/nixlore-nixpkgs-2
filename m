From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Mon, 29 Jun 2020 02:23:34 +0000
Message-ID: <89453.c650867043@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-650867043
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> We don't turn it on for those packages.

> I don't understand what this means.

This is an option that has to be enabled on a per package basis to have an effect. This PR turns it on for 5 packages, simplifying the complexity of their packaging. The other 2 packages this doesn't magically fix the build for, still build since we're not turning on this option for them.

>> Given we're not merging this for 5/7 packages, I'm really hesitant to invest effort in fixing the last two packages, since I feel like it's going to be wasted and not merged.

> If the packages are fixed I don't see an issue with merging this.

Look - this is really frustrating. I'm going out of my way to clean up some complexity in nixpkgs. You're blocking this because I didn't fix every possible bit of complexity. Merging this doesn't introduce more complexity and does a decent job of cleaning up a bunch of code. In general, I prefer to do stuff incrementally, and I'm not going to commit more and more time to something that I can't merge a basic step for.

Also just to be clear, the 2 packages that this won't work for, don't have this enabled yet, so they won't break... I don't understand why the last 2 packages are a blocker for merging.

Also given you said

> Removed trailing whitespace and formatted commit messages, I'll merge after builds pass on darwin.

and then didn't merge, I'm really not excited about investing more effort here since I expect another reason to not merge will come up and it'll be wasted.
