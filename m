From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 01:34:47 +0000
Message-ID: <221109.c1472982693@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#issuecomment-1472982693
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would propose that we may want to slice this PR in two after the commit which dogfoods the implementation into `eval-config.nix`. We may add the the central testing code path via `nixos/lib/testing.nix`.

That would reduce the scope significantly and would allow us to address the residual `nixpkgs.system` issue in the various tests & releases with more deliberation and dedication.
