From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-notify: 1.2.1 -> 1.3.1
Date: Thu, 25 Aug 2022 07:57:06 +0000
Message-ID: <184481.c1226910932@nixpkgs.nixlore.dev>
In-Reply-To: <184481@nixpkgs.nixlore.dev>
References: <184481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184481#issuecomment-1226910932
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eduarrrd According to upstream changes the build system of this tool now also has `make install` so you might don't need the installPhase anymore. Further it includes some tests which we might could run
