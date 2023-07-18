From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use a response file with llvm-ar
Date: Tue, 18 Jul 2023 13:19:17 +0000
Message-ID: <243683.c1640216244@nixpkgs.nixlore.dev>
In-Reply-To: <243683@nixpkgs.nixlore.dev>
References: <243683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243683#issuecomment-1640216244
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there more to the crash? That looks like it happened in clang. This change was made in `postInstall`, so it shouldn’t have affected the build itself.
