From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustPackage: remove git from nativeBuildInputs
Date: Thu, 15 Dec 2022 06:57:05 +0000
Message-ID: <205809.c1352635291@nixpkgs.nixlore.dev>
In-Reply-To: <205809@nixpkgs.nixlore.dev>
References: <205809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205809#issuecomment-1352635291
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what happened is that I rebased on top of master thinking that would resolve the merge conflict but the conflicting change was actually on staging, so I rebased on top of that. However, staging didn't have all of master's commits merged in yet, so those other commits from master were also rebased on top of staging. Urgh.

Continued in https://github.com/NixOS/nixpkgs/pull/206195
