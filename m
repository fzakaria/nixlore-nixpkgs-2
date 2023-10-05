From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft2-clone: 1.69 -> 1.71
Date: Thu, 05 Oct 2023 09:57:43 +0000
Message-ID: <259155.c1748522343@nixpkgs.nixlore.dev>
In-Reply-To: <259155@nixpkgs.nixlore.dev>
References: <259155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259155#issuecomment-1748522343
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub on mobile doesn't let me put down a comment at a code line, but maybe move the expression from `mkDerivation rec {` to `mkDerivation (finalAttrs: {` style while you're changing things?
