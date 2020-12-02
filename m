From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflow/reviewdog: Add shellcheck GitHub Action
Date: Wed, 02 Dec 2020 02:54:31 +0000
Message-ID: <105641.c736955006@nixpkgs.nixlore.dev>
In-Reply-To: <105641@nixpkgs.nixlore.dev>
References: <105641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105641#issuecomment-736955006
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this mark the check red if there is an error and yellow if there is a warning?

No, because checks checks are pass/fail/running, not really pass/error/warn.

> Can we configure shellcheck and exclude things we definitely do not want globally?

Yes.
