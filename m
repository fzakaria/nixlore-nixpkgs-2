From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump minver.nix to 2.8
Date: Sat, 10 Dec 2022 16:56:36 +0000
Message-ID: <203361.c1345306027@nixpkgs.nixlore.dev>
In-Reply-To: <203361@nixpkgs.nixlore.dev>
References: <203361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203361#issuecomment-1345306027
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop 6ffb3a3c2af4995e2e37379620894f18e50d792f – `<nixpkgs/lib>` can be imported independently and doesn't have a version check. The alternative implementations also come at basically no cost and without any maintenance effort.
