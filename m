From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Thu, 10 Feb 2022 03:00:48 +0000
Message-ID: <158534.c1034442438@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1034442438
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be nice if it could use the standard nixpkgs builds of its dependencies.

I started to go down that route (meaning bumping nixpkgs deps as necessary), but most of the pinned dependencies don’t correspond to releases or tags. My guess is they’re tracking HEAD, and the commits are whatever is current at the time. It didn’t seem like a good idea to bump them to some random commit. At least I can still use the nixpkgs derivations and override the commits.
