From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sat, 07 May 2022 18:38:49 +0000
Message-ID: <171928.c1120261831@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1120261831
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is related to the GCC11 update. Gentoo has a [patch](https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch) for it until this if fixed upsteam. Maybe we should apply this one too.
