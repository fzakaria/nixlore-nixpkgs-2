From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocm-related: 5.3.1 -> 5.3.3 & misc changes
Date: Thu, 24 Nov 2022 01:07:54 +0000
Message-ID: <202373.c1325822013@nixpkgs.nixlore.dev>
In-Reply-To: <202373@nixpkgs.nixlore.dev>
References: <202373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202373#issuecomment-1325822013
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my TODO I have:
- Change all relevant derivations from ``rec`` to ``finalAttrs``
- Change all relevant derivation's maintainers to rocm team + previous non-team maintainers

Should I include them in this PR? And if I do, should I roll all of these changes into one commit per derivation?
On one hand the flexibility of just being able to revert each commit if needed is nice, on the other hand it feels like commit spam.
