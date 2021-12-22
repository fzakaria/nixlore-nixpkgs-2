From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] convos: 6.26 -> 6.42
Date: Wed, 22 Dec 2021 10:09:48 +0000
Message-ID: <150538.c999450585@nixpkgs.nixlore.dev>
In-Reply-To: <150538@nixpkgs.nixlore.dev>
References: <150538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150538#issuecomment-999450585
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is quite a big bump to backport to stable

convos 6.26 -> 6.40 contains mostly bugfixes and shouldn't cause any regressions and should be within the criteria for backporting. Meanwhile, 6.42 is out with additional bugfixes so I'll update this PR to 6.42

> and it also has the effect of bumping `CryptPassphraseArgon2`

Crypt::Passphrase::Argon2 0.002 -> 0.003 appears to contain only documentation changes.
