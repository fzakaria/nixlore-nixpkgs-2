From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Fri, 26 Aug 2022 11:39:47 +0000
Message-ID: <185085.c1228388064@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1228388064
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we were mostly thinking about other people using the path for anything at all, possibly defining their own mount unit for it. that would of course clash with the definitions provided here, but these being systemd special cases as they are (we didn't know that!) that'll be even less likely than we thought to begin with. doesn't seem unreasonable to just ignore that possibility altogether.
