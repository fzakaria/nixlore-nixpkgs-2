From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make getExe (writeScript x y) work
Date: Wed, 21 Dec 2022 12:50:05 +0000
Message-ID: <173675.c1361274662@nixpkgs.nixlore.dev>
In-Reply-To: <173675@nixpkgs.nixlore.dev>
References: <173675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173675#issuecomment-1361274662
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this wouldn't match the behavior of `nix run`.

what if we instead check if meta.mainProgram is an absolute path and use that if so

that'll need a change in
https://github.com/NixOS/nix/blob/b1223e1b621ed4ad11562f0ef65c65d1c78c5e4b/src/nix/app.cc#L93-L112


opinions?
