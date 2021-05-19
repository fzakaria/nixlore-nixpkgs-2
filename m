From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: update tests to adapt to matplotlib and sphinx upgrades
Date: Wed, 19 May 2021 17:08:38 +0000
Message-ID: <123698.c844300154@nixpkgs.nixlore.dev>
In-Reply-To: <123698@nixpkgs.nixlore.dev>
References: <123698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123698#issuecomment-844300154
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Sage upstream is already proceeding with a migration to Sphinx 4 (https://trac.sagemath.org/ticket/31696), and the patch I added here is mirrored there. Should I fetchpatch [this single commit](https://git.sagemath.org/sage.git/patch/?id=285ea99487b9dcf8fa917df21a235e5275732e77) from the ticket given that it matches the patch exactly, even if it's part of a larger update we don't want to do at the moment?
