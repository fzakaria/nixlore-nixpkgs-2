From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: unstable-2023-05-19 -> unstable-2023-06-26
Date: Wed, 28 Jun 2023 10:26:00 +0000
Message-ID: <240285.c1611155729@nixpkgs.nixlore.dev>
In-Reply-To: <240285@nixpkgs.nixlore.dev>
References: <240285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240285#issuecomment-1611155729
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When we touch the module we should probably also add an option to enable redis and fix the uwsgiConfig for searxng.

Not sure which part of the uwsgiConfig needs fixing, it looks fine to me. Enabling redis would be a good addition though.

As for the limiter, I'm not sure how that would be integrated properly into the NixOS module as the module defaults to searx instead of searxng but the limiter is (as of now) a searxng-specific feature.
