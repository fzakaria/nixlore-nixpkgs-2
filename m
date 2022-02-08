From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django: 2 -> 3
Date: Tue, 08 Feb 2022 21:39:16 +0000
Message-ID: <158714.c1033087463@nixpkgs.nixlore.dev>
In-Reply-To: <158714@nixpkgs.nixlore.dev>
References: <158714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158714#issuecomment-1033087463
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume we want to eval what breaks and then decide whether to drop django_2 now or give people time to contact the relevant upstreams.

Yes, breakage should be easy to notice and keeping Django 2 around for another two months is fine. Thus this PR also doesn't really close the issue you linked.

Do you think we should add a commit to this PR introducing Django 4?
