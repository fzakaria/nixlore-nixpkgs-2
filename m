From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Mon, 25 Apr 2022 13:13:37 +0000
Message-ID: <168515.c1108555374@nixpkgs.nixlore.dev>
In-Reply-To: <168515@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#issuecomment-1108555374
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've pushed an update that hopefully deals with the failures on linux, although if someone w/ a linux machine could review this PR, I'd be very appreciative.

@techknowlogick Can you correct the 3 issues I pointed out?
1) ~~If it does not error for Darwin, should skip for Linux only.~~
2) ~~Rename package to "kubernetes-helm" to match top-level.~~
3) ~~Add `mainProgram = "helm";`~~
