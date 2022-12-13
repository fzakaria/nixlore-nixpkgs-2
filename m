From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to 22.11 (nix flakes), nvidia in sync mode leads to notebook screen turned off
Date: Tue, 13 Dec 2022 16:29:45 +0000
Message-ID: <204969.c1348995705@nixpkgs.nixlore.dev>
In-Reply-To: <204969@nixpkgs.nixlore.dev>
References: <204969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204969#issuecomment-1348995705
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @GoogleBot42 thanks for the feedback. I am not really aware of which people might know about this problem, so I'll tag some involved in #165188. 
@erplsf @thiagokokada @chekoopa 
Please, if you know more relevant users, could you add them?

I use nixos-harware which sets the default on 'offload', therefore I use the mkforce. Let me know if you see an issue in my logic (I am still not too familiar with nix...).

`(import "${inputs.nixos-hardware}/common/gpu/nvidia/prime.nix")  # default: offload`
