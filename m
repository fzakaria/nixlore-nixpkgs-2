From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3.withProvers: add dontUnpack
Date: Sat, 11 Dec 2021 09:24:43 +0000
Message-ID: <149459.c991569746@nixpkgs.nixlore.dev>
In-Reply-To: <149459@nixpkgs.nixlore.dev>
References: <149459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149459#issuecomment-991569746
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -I nixpkgs=. -p "why3.withProvers []"` compiles successfully, but contains the message: `0 prover(s) added` is that ok?
