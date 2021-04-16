From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *: sha256 = sha256-.. => hash = sha256-..
Date: Fri, 16 Apr 2021 11:22:36 +0000
Message-ID: <112388.c821107339@nixpkgs.nixlore.dev>
In-Reply-To: <112388@nixpkgs.nixlore.dev>
References: <112388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112388#issuecomment-821107339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think standardization on a single format is a good idea to reduce the number of things new users need to learn about but it is simply too soon.

We need to decide if the attribute name should be `narHash`, `hash`, or `integrity` first, and then add support for it  to [`fetchpatch` and `fetchgit`](https://github.com/NixOS/nixpkgs/pull/79987). Only then we will be able to gradually migrate to the new attribute.
