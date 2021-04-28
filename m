From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Wed, 28 Apr 2021 17:05:21 +0000
Message-ID: <115523.c828623703@nixpkgs.nixlore.dev>
In-Reply-To: <115523@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#issuecomment-828623703
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should just unpack all modules into separate derivations and put only the ones an app needs in its runtime `--module-path`. That way we do get sharing, because different apps will use outputs of the same derivations.
> A similar trick can be done for non-`modules` files.

That's an interesting idea - hard to predict if it's be worth the extra complexity though..
