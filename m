From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Tue, 07 Nov 2023 08:19:36 +0000
Message-ID: <233628.c1798015545@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1798015545
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sphinx build failure on x86_64-linux seems to be intermittent / load-related.  Let's try again:

@OfBorg build mesa mesa.passthru.tests stdenv stdenv.passthru.tests
