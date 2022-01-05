From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Wed, 05 Jan 2022 18:03:58 +0000
Message-ID: <153476.c1005953451@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1005953451
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat feature.

Still, the way you've done this, it will be enabled in all configurations because you've left the default as `true`. Presumably you were meaning to only enable it in `unbound-full`?
