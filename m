From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls does not build with pkgsMusl
Date: Fri, 06 Jun 2025 13:54:20 +0000
Message-ID: <119568.c2949345892@nixpkgs.nixlore.dev>
In-Reply-To: <119568@nixpkgs.nixlore.dev>
References: <119568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119568#issuecomment-2949345892
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected the problem and it was introduced with this commit
3433550d61f8fddffd7d99633490fbfcfabcc3a6
when gnutls went from 3.8.6 to 3.8.9.

@MisileLab could you please have a look if there is a way to fix/workaround the problem.
