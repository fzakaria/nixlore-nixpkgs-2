From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.4.4 -> 2.4.5
Date: Sat, 19 Feb 2022 23:15:49 +0000
Message-ID: <160826.c1046122560@nixpkgs.nixlore.dev>
In-Reply-To: <160826@nixpkgs.nixlore.dev>
References: <160826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160826#issuecomment-1046122560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it's best if I take my hands back off this package and someone else takes over.

Not your fault that `perlPackages.XMLParser` is broken.

---

Anyone has any idea how to fix it? Is it just the test or code used by other things? Otherwise we need to revert this update until someone can fix it because right now every PR is red and normally can't be merged and staging would never advance.
