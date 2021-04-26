From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dtoa: disable hardening feature based on more accurate condition
Date: Mon, 26 Apr 2021 21:29:12 +0000
Message-ID: <120714.c827158509@nixpkgs.nixlore.dev>
In-Reply-To: <120714@nixpkgs.nixlore.dev>
References: <120714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120714#issuecomment-827158509
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `strictoverflow` a general problem with clang? In that case we should add it to `hardening_unsupported_flags` for clang?
