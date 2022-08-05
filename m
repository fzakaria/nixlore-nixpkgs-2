From: "ethindp" <ethindp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatboot: 11.2.0-4 -> 12.1.0-2
Date: Fri, 05 Aug 2022 18:19:53 +0000
Message-ID: <182414.c1206724735@nixpkgs.nixlore.dev>
In-Reply-To: <182414@nixpkgs.nixlore.dev>
References: <182414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182414#issuecomment-1206724735
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi I genuinely have no idea why that's being caused. I might be wrong but I feel like these errors are specific to the projects in question and not due to the version of Gnat in particular. I don't understand why since coreboot-toolchain builds its own version of gnat, so this shouldn't be happening. I'm not sure how to go about fixing the other failures, unfortunately. It might be worth investigating this in separate PRs.
