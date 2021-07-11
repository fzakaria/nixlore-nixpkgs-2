From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: update stackage and hackage
Date: Sun, 11 Jul 2021 09:54:42 +0000
Message-ID: <129606.c877772033@nixpkgs.nixlore.dev>
In-Reply-To: <129606@nixpkgs.nixlore.dev>
References: <129606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-877772033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We won't be able to fix rel8 (release won't come in time) and an opaleye downgrade is not an option (part of stackage). I guess I'll try overriding an older opaleye version in, but just leaving it broken is also fine by me.

See https://github.com/circuithub/rel8/issues/95#issuecomment-877715705.
