From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Wed, 26 Aug 2020 07:59:56 +0000
Message-ID: <94858.c680724249@nixpkgs.nixlore.dev>
In-Reply-To: <94858@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#issuecomment-680724249
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently I had more luck with `--arg useKvmNestedVirt true --arg use64bitGuest true` on the intel box, and got tests to succeed there. :tada: 

Let's merge this, we can improve these things later.
