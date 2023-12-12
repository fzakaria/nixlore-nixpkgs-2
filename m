From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] `__cleanAttrs`: Clean packages that don't expose all internals
Date: Tue, 12 Dec 2023 09:33:15 +0000
Message-ID: <217243.c1851641234@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1851641234
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This idea was good, but `mkDerivation` can not sustain it.
It appeared as low hanging fruit, but it was ever so slightly _too much_, as exemplified by https://github.com/NixOS/nixpkgs/pull/217243#issuecomment-1835219430.

EDIT: last discussion may resume in https://github.com/NixOS/nixpkgs/issues/273815
