From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Tue, 01 Mar 2022 21:50:33 +0000
Message-ID: <153476.c1055894771@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1055894771
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps take a hint from the systemd situation that's explained in the arguments and make the `python` argument default to `null` too. I'd also suggest defaulting to `python3` for `unbound-full`. We really want to have as few things as possible using python2.
