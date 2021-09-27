From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Mon, 27 Sep 2021 21:18:11 +0000
Message-ID: <136909.c928289591@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-928289591
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to support both Nix and English, we should not do away with `literalExample` in `defaultText` but make author choose between the two. Without knowing this choice, we won't be able to render the docs correctly.
I'm ok with incremental changes as long as they're compatible with the end goal. So this lgtm apart from the removal of `literalExample` from `defaultText`  definitions and recommending its omission.
