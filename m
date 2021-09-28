From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Tue, 28 Sep 2021 10:00:59 +0000
Message-ID: <136909.c929041340@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-929041340
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth OK, I'll restore `defaultText = literalExample "..."` everywhere `...` is Nix and remove the `literalExample` from `lib/options.nix`.

But then I'd also like to rename it, would `literalExpression` be okay?
