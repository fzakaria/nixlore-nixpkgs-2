From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Finally remove deprecated types.optionSet
Date: Fri, 18 Mar 2022 20:28:18 +0000
Message-ID: <164651.c1072774183@nixpkgs.nixlore.dev>
In-Reply-To: <164651@nixpkgs.nixlore.dev>
References: <164651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164651#issuecomment-1072774183
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Damn, I didn't know about that ancient test case. I don't see any reliance on `optionSet`, but I removed that in another commit, it's not useful anymore.

Yeah option merging might be undertested, though we can be reasonably sure it won't break due to the NixOS tests making use of a lot of NixOS modules with various merging operations. Wouldn't hurt to have more specific test cases though, but out of scope for this PR.
