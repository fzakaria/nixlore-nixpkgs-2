From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udevil: refactor and fix #35650
Date: Mon, 26 Jul 2021 03:54:38 +0000
Message-ID: <128841.c886351626@nixpkgs.nixlore.dev>
In-Reply-To: <128841@nixpkgs.nixlore.dev>
References: <128841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128841#issuecomment-886351626
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin , why are we adding the devmon service? All this does is to (try to) spawn an invalid instance named `devmon@multi-user`?
