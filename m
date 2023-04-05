From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Wed, 05 Apr 2023 17:07:40 +0000
Message-ID: <224822.r1373346299@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#pullrequestreview-1373346299
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's a reasonable change.

There is a mild chance to produce crashing binaries as a result, but it should be fixable on one-by-one case and should not be too widespread (my guesstimate is less than 10 affected packages).

Reviewed-by: trofi <trofi@users.noreply.github.com>
