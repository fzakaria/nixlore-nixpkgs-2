From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: build extraUtils without compiler
Date: Thu, 20 Jul 2023 05:28:18 +0000
Message-ID: <213782.c1643237008@nixpkgs.nixlore.dev>
In-Reply-To: <213782@nixpkgs.nixlore.dev>
References: <213782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213782#issuecomment-1643237008
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This silently broke stripDirs because runCommand doesn't include bintools. Fix in https://github.com/NixOS/nixpkgs/pull/244449
Discovered in https://github.com/NixOS/nixpkgs/pull/207101
