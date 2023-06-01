From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.concatMapAttrs: Simplify stack trace
Date: Thu, 01 Jun 2023 11:58:01 +0000
Message-ID: <235197.c1571916251@nixpkgs.nixlore.dev>
In-Reply-To: <235197@nixpkgs.nixlore.dev>
References: <235197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235197#issuecomment-1571916251
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your motivation and don't think merging this PR quickly was inherently bad. It's just that not all Nixpkgs contributors hold themselves up to the same standards, so this kind of thing tends to occasionally go wrong and break things. And it's of course difficult to differentiate here, so the next best thing is to normalize some generous safety margins, even though they might feel (and be) unnecessary in some situations.
