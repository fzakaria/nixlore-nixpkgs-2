From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Mon, 08 Nov 2021 20:21:17 +0000
Message-ID: <141400.c963540527@nixpkgs.nixlore.dev>
In-Reply-To: <141400@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#issuecomment-963540527
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to resist commenting because I don't want my fuzzy thoughts to drag a material improvement back to the bikeshed, but there's one bit I want to tease out now in the hopes that this plants seeds for later.

I think I see at least two tensions that make this resist comfortable naming:
1. the distinction is _how_ (or 3 hows), which doesn't readily fit in the what-heavy naming conventions?
2. the focus is best practices and sane defaults, but naming it by adding 1-3 qualifications would imply progressively narrower use-cases?

This isn't the right time, but at some point I think it would be good to consolidate these names/implementations to avoid overwhelming new users with runaway combinatorial names.
