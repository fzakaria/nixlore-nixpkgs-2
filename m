From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyppo: fix build
Date: Sat, 23 Apr 2022 18:12:49 +0000
Message-ID: <169983.c1107553647@nixpkgs.nixlore.dev>
In-Reply-To: <169983@nixpkgs.nixlore.dev>
References: <169983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169983#issuecomment-1107553647
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

graspologic has not built on hydra for over a year: https://hydra.nixos.org/build/174127790, and doesn't build after this PR fixing its dependency. it would be better to just mark as broken or remove it i think
