From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.26.2 -> 0.26.5
Date: Wed, 05 Oct 2022 08:43:10 +0000
Message-ID: <194543.c1268133287@nixpkgs.nixlore.dev>
In-Reply-To: <194543@nixpkgs.nixlore.dev>
References: <194543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194543#issuecomment-1268133287
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks compilation on macOS. Fixing it on aarch64-darwin should be easy because of the newer SDK but on x86_64 it's going to be difficult. I'll file an issue upstream to hopefully restore compatibility.
