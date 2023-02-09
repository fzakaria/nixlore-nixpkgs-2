From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-layer-shell: fix cross compilation
Date: Thu, 09 Feb 2023 18:48:58 +0000
Message-ID: <211502.c1424661574@nixpkgs.nixlore.dev>
In-Reply-To: <211502@nixpkgs.nixlore.dev>
References: <211502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211502#issuecomment-1424661574
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked and `wayland` does not contain `wayland-client.pc` on darwin, only `wayland-scanner.pc`
also checked that `gtk-layer-shell` was failing before this pr

lets mark it linux only
