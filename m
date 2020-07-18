From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpentTX doesn't compile due to gcc version
Date: Sat, 18 Jul 2020 21:51:53 +0000
Message-ID: <93438.c660547619@nixpkgs.nixlore.dev>
In-Reply-To: <93438@nixpkgs.nixlore.dev>
References: <93438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93438#issuecomment-660547619
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for quick reply @lopsided98 It was my mistake indeed. I used `nix-env` for installing it but I've updated channel only for root not for the user I was running nix-env with. `nix-channel --update` fixed the problem for me.
