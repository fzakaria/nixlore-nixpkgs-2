From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix c++ headers when same triplet cross compiling
Date: Thu, 29 Jun 2023 00:33:05 +0000
Message-ID: <240435.c1612273729@nixpkgs.nixlore.dev>
In-Reply-To: <240435@nixpkgs.nixlore.dev>
References: <240435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240435#issuecomment-1612273729
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it doesn't fix the entire build, it only fixes c++ compilation. There's more issues in the linking after the compilation completes successfully (still looking into those, they look like a repeat of https://github.com/NixOS/nixpkgs/issues/40797).
