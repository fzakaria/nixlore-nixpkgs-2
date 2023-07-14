From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.adv_cmds: fix build with clang 16
Date: Fri, 14 Jul 2023 22:49:41 +0000
Message-ID: <243540.c1636528300@nixpkgs.nixlore.dev>
In-Reply-To: <243540@nixpkgs.nixlore.dev>
References: <243540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243540#issuecomment-1636528300
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A derivation local to darwin.adv_cmds?

Yeah, a tiny one hidden away that plucks out (by linking or copying) just the file that we want.
