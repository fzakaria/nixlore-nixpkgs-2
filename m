From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Fri, 23 Oct 2020 11:59:46 +0000
Message-ID: <101367.c715298347@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-715298347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I think an improvement is still possible. It's possible to recognize whether an user is using flakes or not and provide a different message depending on that.

Indeed that would be ideal, though I'm not sure how would I do that - should it be a check of the current `nix.package.version`? Is that possible in the scope of that meta?
