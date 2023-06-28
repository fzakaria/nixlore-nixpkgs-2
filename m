From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Wed, 28 Jun 2023 09:09:30 +0000
Message-ID: <232505.c1611048685@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1611048685
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Thanks for pointing me towards this. Unfortunately the existing PR might have a different direction right now. https://github.com/systemd/systemd/issues/28075#issuecomment-1611025617

Let's wait on how this develops for a few days, depending on this I'll decide on whether to get started with a custom locking solution instead.
