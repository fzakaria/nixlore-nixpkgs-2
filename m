From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 20:03:35 +0000
Message-ID: <242026.c1631437892@nixpkgs.nixlore.dev>
In-Reply-To: <242026@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#issuecomment-1631437892
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That you first need to dust it off and immediately several outdated things where found which where no longer true.

That's indeed what dusting off means. The changes needed here are things that came in the past 3 ish months only. It's not like this has languished for 2 years. Everything in this module would have worked, it just wouldnt have been the most optimal way to configure this anymore. Regardless basically all of that has been addressed.

>> The main point of this PR is the alternative api layout, which would be more effort to change.

> I think it should be rather easy to change the other PR to attrsOf submodules.

I don't much care which PR gets merged if we get the attrsOf api

>> And my ulterior motive here is obviously to keep the nixos module looking close to the rest of the external module to save time when porting the rest of the it in the future.

> Sure but that is nothing which should influence the decision we take.

This was only to say that from my perspective your "time efficiency" argument held no sway.

> I think the other PR is having a more cleaned up implementation which is easier to understand and we should take that one.

I've worked with this codebase for 3 years so I'm incapable of seeing what's hard to understand or "messy" here. I'd appreciate it if you could point out anything specific, rather than handwaving and saying it's generally bad
