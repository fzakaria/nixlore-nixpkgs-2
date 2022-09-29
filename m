From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: do not remove regexp/syntax/make_perl_groups.pl
Date: Thu, 29 Sep 2022 10:35:11 +0000
Message-ID: <193493.c1262091522@nixpkgs.nixlore.dev>
In-Reply-To: <193493@nixpkgs.nixlore.dev>
References: <193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193493#issuecomment-1262091522
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could just need to check if `(go.overrideAttrs (prev: { patchPhase = false; }))` works, then we don't need to make any changes (apart from the perl file).
