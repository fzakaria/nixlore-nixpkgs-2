From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/submitting-changes: should -> must
Date: Sun, 23 May 2021 20:49:26 +0000
Message-ID: <124167.c846622597@nixpkgs.nixlore.dev>
In-Reply-To: <124167@nixpkgs.nixlore.dev>
References: <124167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124167#issuecomment-846622597
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais I may (as non-native speaker :)) be missing something, but IIRC this isn't a hard rule. To be clear, to me this reads as "every single mass-rebuild has to go to `staging`". But some security fixes (that were also mass-rebuilds) were merged into master right away, see for instance https://github.com/NixOS/nixpkgs/pull/117588#issuecomment-806789806 (`openssl: 1.1.1j -> 1.1.1k`). Also I seem to recall that mass-rebuilds with security fixes were also merged into `staging-next` when appropriate.
