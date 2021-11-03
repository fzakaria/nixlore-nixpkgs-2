From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] firefox: 93.0 -> 94.0; firefox-esr-91: 91.2.0esr -> 91.3.0esr; firefox-esr-78: mark insecure; firefox-esr: redirect to firefox-esr-91]
Date: Wed, 03 Nov 2021 15:13:25 +0000
Message-ID: <144296.c959395895@nixpkgs.nixlore.dev>
In-Reply-To: <144296@nixpkgs.nixlore.dev>
References: <144296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144296#issuecomment-959395895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice, they changed that in a minor version then.

Edit: Oh no, I set the version bound for rust 1.55 too high in https://github.com/NixOS/nixpkgs/pull/144296/commits/0e39f08e74410d167eaedf561a28f656c7e8ac41, so that regressed.
