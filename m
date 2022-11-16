From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: unstable-2021-10-20 -> unstable-2022-11-14
Date: Wed, 16 Nov 2022 09:51:05 +0000
Message-ID: <201468.c1316710082@nixpkgs.nixlore.dev>
In-Reply-To: <201468@nixpkgs.nixlore.dev>
References: <201468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201468#issuecomment-1316710082
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it should rather live in the nsncd test suite itself. We should add some wire format tests.

We had some before the rebase: https://github.com/NinjaTrappeur/nsncd/commit/2a88241f1b9c0ad26951fb7d2744922607662aa0#diff-148e623ad4cdaab49b81901460099f4efe7900e8c57e4f7a0ff6778589be01f8R412. We should probably bring them back and extend them.

Let's discuss that on the nsncd repo though, it's not nixpkgs-related :)
