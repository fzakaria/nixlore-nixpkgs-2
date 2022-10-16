From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Sun, 16 Oct 2022 10:40:33 +0000
Message-ID: <194420.c1279942559@nixpkgs.nixlore.dev>
In-Reply-To: <194420@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#issuecomment-1279942559
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSearch support is probably the way forward for parsedmarc as well. Currently, they've just pinned the old version of the `elasticsearch` python package to maintain compatibility - one alternative would be for us to do the same once we have an OpenSearch module in place.
