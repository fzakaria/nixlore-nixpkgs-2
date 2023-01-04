From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 04 Jan 2023 14:07:35 +0000
Message-ID: <201859.c1370972515@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1370972515
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having software being unmaintained or abandoned does not immediately make it insecure.

It's also about removing a lot of unamaintained packages from Nixpkgs, which a major source of annoyance.
If half of these packages were properly maintained (at least downstream) removing python2 would have been much easier, instead almost none of the pinged maintainers is replying and other people have to do their work.

By marking the packages as broken we force new maintainers to step up and identify the packages nobody cares about anymore, the next in line for removal. The next stable relase is pretty far away so now it's the best time to do this.
