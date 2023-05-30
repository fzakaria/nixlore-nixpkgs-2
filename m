From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sddm-unstable
Date: Tue, 30 May 2023 21:41:39 +0000
Message-ID: <233965.c1569142721@nixpkgs.nixlore.dev>
In-Reply-To: <233965@nixpkgs.nixlore.dev>
References: <233965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233965#issuecomment-1569142721
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexjp ~~I think you should avoid modifying `CompositorCommand`, as it is already correctly handled by Nix.~~
It's not, I mistook it for `SessionDir`

I don't know the effects of `GreeterEnvironment` though.
