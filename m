From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Providing Nix / TeXLive dependencies with a custom LaTeX package
Date: Thu, 13 Apr 2023 08:43:09 +0000
Message-ID: <213632.c1506579997@nixpkgs.nixlore.dev>
In-Reply-To: <213632@nixpkgs.nixlore.dev>
References: <213632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213632#issuecomment-1506579997
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Where is the documentation about this change? I have [issue loading my custom packages](https://gist.github.com/drupol/5af44ec05f950248dbb4ecdf728ee26b).~~

Edit: found it here: https://nixos.org/manual/nixpkgs/unstable/#sec-language-texlive-custom-packages

~~That said, I'm still unable to get my custom packages working... investigations ongoing...~~

Ok I got everything working, see the commit at https://code.europa.eu/pol/european-commission-latex-beamer-theme/-/commit/169bd27c1934cde8ea105fefea2197f529937b3b

One thing I didn't like so much is that we now MUST add the `version` attributes.

Besides that, it's working again.
