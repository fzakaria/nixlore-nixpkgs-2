From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setserial: fix cross compilation
Date: Wed, 20 Jul 2022 04:46:13 +0000
Message-ID: <182169.r1044413071@nixpkgs.nixlore.dev>
In-Reply-To: <182169@nixpkgs.nixlore.dev>
References: <182169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182169#pullrequestreview-1044413071
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Change looks good, but on a closer glance, I'm not sure if I like the commit message wording. This is *very* nitpicky (and I'm sorry, if you feel like this nit is unjustified, feel free not to not make any further changes and I'll merge anyways), but wouldn't it make more sense to say something loke "a native build dependency" instead of "a nativeBuildDependencies" in the commit description, especially considering the fact that the key is `nativeBuildInputs` (as opposed to it being `nativeBuildDependencies`)?

Let me know what you think, thanks.
