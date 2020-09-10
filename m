From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.18.8 -> 1.19.1
Date: Thu, 10 Sep 2020 07:40:40 +0000
Message-ID: <96446.c690053609@nixpkgs.nixlore.dev>
In-Reply-To: <96446@nixpkgs.nixlore.dev>
References: <96446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96446#issuecomment-690053609
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've been away on vacation.

If there's any doubt whether users of kubernetes should be aware of this upgrade, I see no reason _not_ to include a release note. It doesn't have to be particularly in-depth, but if we know there's a pitfall here regarding go 1.15 and CN/SANS, let's at least mention it. Other than that, LGTM. Can merge and backport as soon as it has a release note :)
