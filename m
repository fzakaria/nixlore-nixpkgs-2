From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dendrite: 0.8.9 -> 0.9.1
Date: Fri, 05 Aug 2022 22:06:00 +0000
Message-ID: <185120.c1206971624@nixpkgs.nixlore.dev>
In-Reply-To: <185120@nixpkgs.nixlore.dev>
References: <185120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185120#issuecomment-1206971624
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah wait, I imported this into a NixOS config to test it - didn't see that `buildGoModule` was pinned in the package call. It would have been called with the default `buildGoModule` so presumably it'll work with it unpinned.
