From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Fri, 30 Dec 2022 22:03:54 +0000
Message-ID: <208168.r1233296952@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#pullrequestreview-1233296952
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is much needed.

Regarding naming: I agree that `isCoercibleToString` is ambiguous and should go. I think the chosen names are fine, but I think we could probably be bold and coin "string-like" for the simple coercion behaviour.

Also the new functions should probably be exposed in `lib/default.nix`.
