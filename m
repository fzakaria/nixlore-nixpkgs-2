From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.36.0 -> 0.37.0
Date: Fri, 19 Aug 2022 10:54:50 +0000
Message-ID: <173870.c1220536006@nixpkgs.nixlore.dev>
In-Reply-To: <173870@nixpkgs.nixlore.dev>
References: <173870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173870#issuecomment-1220536006
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata I will have a look at it; can see that hydra reports a failure on `x86_64-darwin` at https://hydra.nixos.org/build/187449906; apparently since wasmtime 0.37 back in May 22nd (https://hydra.nixos.org/build/177848118). I didn't realize this one and I actually removed the broken attribute in https://github.com/NixOS/nixpkgs/pull/178457 because I could not see any issue at all 🤦 

I will try to reproduce what hydra is reporting and mark the package as broken or try to fix the build...
