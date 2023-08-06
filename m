From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/patchelf hook: filter any RPATHs outside $NIX_STORE
Date: Sun, 06 Aug 2023 07:51:25 +0000
Message-ID: <247478.c1666762542@nixpkgs.nixlore.dev>
In-Reply-To: <247478@nixpkgs.nixlore.dev>
References: <247478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247478#issuecomment-1666762542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I'm opening just to get initial feedback.  I haven't done any testing yet, etc.

I can imagine conditioning this like `"${IN_NIX_SHELL:-}" != "impure"`, for example.
