From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: wrapAppsHook: unify wrapper generation Gapps/Python/Qt/...
Date: Mon, 12 Jun 2023 12:25:00 +0000
Message-ID: <102949.c1587237994@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949#issuecomment-1587237994
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it's 2023, it's been 6 years since https://github.com/NixOS/nixpkgs/issues/25351, we're still shipping broken packages but we now have structured attributes (opt-in via `__structuredAttrs = true`) in stdenv. What's the next step?

If this is not going to be done for the couple of release, I would ask you to reconsider merging https://github.com/NixOS/nixpkgs/pull/83321, which works well and is a significantly simpler solution. I understand the appeal of a grand unified wrapping scheme to solve all this issues, but if it's going to take ten years, I rather implement the stop gap solution now: it's not going to make the matter any worse.
