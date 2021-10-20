From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Common lisp update
Date: Wed, 20 Oct 2021 10:06:28 +0000
Message-ID: <142209.c947520376@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209#issuecomment-947520376
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a switch to SBCL 2.1.9 now. The only package that broke was Esrap and I was able to patch that with changes from upstream that should land in the next Quicklisp release.
