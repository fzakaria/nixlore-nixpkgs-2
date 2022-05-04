From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra-unstable does not build on `master`
Date: Wed, 04 May 2022 15:53:20 +0000
Message-ID: <171406.c1117520089@nixpkgs.nixlore.dev>
In-Reply-To: <171406@nixpkgs.nixlore.dev>
References: <171406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171406#issuecomment-1117520089
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build hydra-unstable on master in https://github.com/ivan/nixpkgs/commits/hydra-on-master

I applied most of #160202 (the later commits I could not apply), updated Hydra again, reverted nixUnstable twice, and added some missing build inputs.
