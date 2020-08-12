From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Wed, 12 Aug 2020 13:54:18 +0000
Message-ID: <91792.c672885192@nixpkgs.nixlore.dev>
In-Reply-To: <91792@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#issuecomment-672885192
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcpetruzza I _assume_ most people are currently using `kakoune`, rather than `kakoune-unwrapped`, so this alias won't help them.  I merged this PR locally, and I needed to change quite a few things.  See here: https://github.com/eraserhd/dotfiles/commit/a9e8c5d6f7324e3f07de9f70d306262ab3a5b270

I get the naming thing, and that's really unfortunate.

&lt;rant/&gt;Names are the principle method of abstraction in functional programming, and they should tell the caller their contract and hide the implementation details if possible....   hrmmm... &lt;rant/&gt;

Ok, how about `kakoune-without-plugins` and `kakoune`, with a deprecated alias `kakoune-unwrapped` for `kakoune-without-plugins` and a deprecated function wrapper `wrapKakoune`?

(Also, this PR now has conflicts from the recent release.)
