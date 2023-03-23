From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Thu, 23 Mar 2023 18:51:23 +0000
Message-ID: <222236.c1481728295@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1481728295
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these changes will upset more and more users as everyone updates. I suggest to revert both PRs, and instead of suppressing the fire with more last minute changes like `optimizeForVeryHighDPI`:
1. Open the PR for review and ask for more input on the API.
2. Require testing from users with 10 different screens at least. This is a breaking change that shouldn't have been merged without extensive testing on ~100dpi, ~200dpi and 300+ dpi screens.

Hostility is not nice or motivating towards contributors putting in the work, but some thoughts and consideration should be put towards end users. People are & will be wasting hours trying to figure out what suddenly happened while their config is untouched.
