From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: 2.6.13 -> 2.7.1
Date: Mon, 14 Dec 2026 01:53:55 +0000
Message-ID: <571737.r6323633917@nixpkgs.nixlore.dev>
In-Reply-To: <571737@nixpkgs.nixlore.dev>
References: <571737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571737#pullrequestreview-6323633917
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214015355.JUa2UbpS1skC7CpdHPGD56oYg1Rq7-oUHAsvAb5YYpY@z>

this generally looks fine; i don't use openldap and i'll leave actually testing the program to you, the maintainer. my understanding is that the database format stuff with lmdb may require some manual care, but im not certain what form that takes. im looking at https://www.openldap.org/doc/admin27/appendix-upgrading.html; do we require any module changes?

but ive tested reverse dependents of libldap in nixpkgs itself and they generally seem good to me.
