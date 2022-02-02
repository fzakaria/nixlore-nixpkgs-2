From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vengi-tools: 0.0.14 -> 0.0.17 and related changes
Date: Wed, 02 Feb 2022 14:49:32 +0000
Message-ID: <156334.c1028016025@nixpkgs.nixlore.dev>
In-Reply-To: <156334@nixpkgs.nixlore.dev>
References: <156334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156334#issuecomment-1028016025
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They didn't add that flag though?

Huh, right. I was looking at this comment: https://github.com/NixOS/nixpkgs/pull/99133#issuecomment-708088918

But it was removed again here: https://github.com/NixOS/nixpkgs/pull/99133/commits/db14c1a7860966b40cdb11cd4d851ec87f8e607c

I don't understand why though.

But fine, the darwin failure is probably because the SDK is too old, and will eventually updated. So how about marking the package as broken on `x86_64-darwin` and add a comment that one should try and build it again when a newer SDK is merged?
