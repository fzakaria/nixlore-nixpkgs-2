From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: check disallowed references with jitSupport disabled
Date: Thu, 12 Nov 2020 17:56:02 +0000
Message-ID: <103584.c726239277@nixpkgs.nixlore.dev>
In-Reply-To: <103584@nixpkgs.nixlore.dev>
References: <103584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103584#issuecomment-726239277
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but I wonder if it'll actually be detected and fixed if at some point, a future version of ruby will add another point of reference to cc (not handled currently).. @lilyball thinks (I think) there should be a ruby derivation built by Hydra that doesn't reference cc.

I don't really have an opinion, I don't use Ruby (aside from one website that uses Jekyll for historical reasons). I just happened to see the topic on Discourse & it's usually good to match a `removeReferencesTo` with a `disallowedReferences`. Saved the day in a private Nix repo a few times ;).
