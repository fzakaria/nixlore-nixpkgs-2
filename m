From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Terraform cleanup
Date: Thu, 17 Jun 2021 12:40:18 +0000
Message-ID: <126919.c863204632@nixpkgs.nixlore.dev>
In-Reply-To: <126919@nixpkgs.nixlore.dev>
References: <126919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126919#issuecomment-863204632
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing @flokli mentioned but was not addressed:

>  We just entirely drop them? In that case, we need to add a throw to the aliases, and add a changelog entry.

I think the changelog entry is particularly important since the upgrade from 0.12 to 1.0 is not automatic, and requires non-trivial steps.
