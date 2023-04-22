From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Sat, 22 Apr 2023 07:23:49 +0000
Message-ID: <226048.c1518545404@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1518545404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you should compare to an evaluation of the specific commit you based your changes on.

That's the link I posted.

Such timeouts are normal.  The darwin builders are just less reliable than linux ones 🤷🏽  But this time it was unlucky to happen during stdenv bootstrapping, so everything got failed.  I'll make sure it gets built and then restart everything.
