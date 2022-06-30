From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.colord: fix build
Date: Thu, 30 Jun 2022 23:18:45 +0000
Message-ID: <179682.c1171764405@nixpkgs.nixlore.dev>
In-Reply-To: <179682@nixpkgs.nixlore.dev>
References: <179682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179682#issuecomment-1171764405
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build due to having recently acquired a transitive dependency of gperftools, which is currently broken on Musl.  Will be fixed by #179102 due to it upgrading gperftools.
