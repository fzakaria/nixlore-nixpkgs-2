From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Sun, 03 Oct 2021 18:51:29 +0000
Message-ID: <101367.c933005542@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-933005542
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> flakes is about improving purity so recommending `--impure` loooks like the opposite of what we want. Reimporting nixpkgs is s uperior solution IMO. Not sure how to communicate that, point at the nixflake wiki page with this solution described ?

Yea the problem is that it's impossible for that message to know whether it is being evaluated because someone imported Nixpkgs or because someone tried to evaluate a package from Nixpkgs' repo. In the first case I totally agree it'd be a bad advice. I'm not sure there's something we can do.. I'll close this.
