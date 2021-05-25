From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-raze: 0.2.10 -> 0.12.0
Date: Tue, 25 May 2021 07:06:18 +0000
Message-ID: <119531.c847605367@nixpkgs.nixlore.dev>
In-Reply-To: <119531@nixpkgs.nixlore.dev>
References: <119531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119531#issuecomment-847605367
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update has introduced a build failure on darwin, as the self tests fail with `Too many open files`: https://hydra.nixos.org/build/143411545.
