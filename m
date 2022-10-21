From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-effects: changed source repository
Date: Fri, 21 Oct 2022 01:05:41 +0000
Message-ID: <180816.c1286328703@nixpkgs.nixlore.dev>
In-Reply-To: <180816@nixpkgs.nixlore.dev>
References: <180816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180816#issuecomment-1286328703
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we deprecate the current package and add a new one, so that downstream users are aware of this upstream switch?

Note that the current `sway-effects` in nixpkgs has security holes by not implementing `ext-session-lock` protocol  https://github.com/swaywm/swaylock/issues/204 . Though this requires master `sway` to work.
