From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.13.3 -> 2.13.4
Date: Sat, 28 May 2022 18:17:48 +0000
Message-ID: <175044.c1140308681@nixpkgs.nixlore.dev>
In-Reply-To: <175044@nixpkgs.nixlore.dev>
References: <175044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175044#issuecomment-1140308681
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Have you seen the build failure on aarch64? Do you know if that is a regression?
> 
Thanks for checking! Assuming you're talking about the aarch64_darwin failure, it's not a regression. It's just that the pari derivation assumes Darwin implies x86_64 because Darwin support was added five years ago. Could be easy to fix but I don't have a machine to test it on.
