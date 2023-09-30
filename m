From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Sat, 30 Sep 2023 16:00:35 +0000
Message-ID: <255810.c1741799022@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1741799022
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the current design, [hooks can't not propagate inputs](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs.makeSetupHook-attributes) (I guess it's just a matter of adding the argument, but maybe it was done this way for a reason?).

I mean just using `substitutions` to use a absolute path to the binary
