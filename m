From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: deprecate phases
Date: Sat, 17 Jul 2021 22:36:24 +0000
Message-ID: <130194.c881969030@nixpkgs.nixlore.dev>
In-Reply-To: <130194@nixpkgs.nixlore.dev>
References: <130194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130194#issuecomment-881969030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPhase is probably a no op. We should only disable it if it is causing problems.
