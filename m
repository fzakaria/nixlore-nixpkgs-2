From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Thu, 12 May 2022 21:03:29 +0000
Message-ID: <170828.c1125419146@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1125419146
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce test time it might also help to remove tests that take, say, >= 5s or so. There are some that take 10s or longer, it may or may not be worth disabling some of those to still get reasonable coverage but also more reasonable build times.
