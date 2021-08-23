From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: improve errors for `options`/`config`-mixups
Date: Mon, 23 Aug 2021 21:16:50 +0000
Message-ID: <131205.c904139296@nixpkgs.nixlore.dev>
In-Reply-To: <131205@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205#issuecomment-904139296
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure this should be a separate function indeed. nix is lazy for a reason, we can separate these things logically and then compose them together without incurring extra costs.
