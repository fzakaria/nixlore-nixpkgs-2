From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Tue, 30 Jun 2020 15:17:41 +0000
Message-ID: <89954.c651860996@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-651860996
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it was too hacky to change the build-parameters in this way (I don't often do it and usually not on this scale). If you could get it to reproduce using nix-build it would make it easier to get the same environment.

If I understand it correctly it worked with llvm 9?
There are some changes to the Plugin-Infrastructure from 9 to 10. They could cause a problem (but didn't for the simple tests I did).

Edit: Have you tried it using a different distribution?
