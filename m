From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Wed, 30 Apr 2025 23:49:36 +0000
Message-ID: <252310.c2843747763@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2843747763
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option would be to just configure compilers to enable PIE by default rather than injecting `-pie` in our wrappers (and then explicitly disabling it when it’s in `hardeningDisable`). I would prefer we move in that direction in general, but of course it requires more work than this current diff.

I mean yeah, anything that moves the needle it's kind of absurd we haven't enabled this yet lol,
