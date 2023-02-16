From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] harfbuzz: add patch for CVE-2023-25193
Date: Thu, 16 Feb 2023 19:01:21 +0000
Message-ID: <216513.c1433575449@nixpkgs.nixlore.dev>
In-Reply-To: <216513@nixpkgs.nixlore.dev>
References: <216513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216513#issuecomment-1433575449
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I followed that discussion and my impression was that it doesn't break many real-world use cases. Do you think it would be any less disruptive if we were to choose a larger fixed limit?

Porting the algorithm-redesign patch may prove tricky and bumping our stable distribution two major versions isn't a serious option. We can't be the only distribution in this situation - there must be some demand for a stable backport.

Debian appear to be treating this as a minor issue https://security-tracker.debian.org/tracker/CVE-2023-25193, so maybe we should just be more patient and wait for the community to come up with a solution.
