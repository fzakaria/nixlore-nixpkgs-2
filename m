From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vllm: init at 0.3.1
Date: Thu, 24 Aug 2023 11:06:29 +0000
Message-ID: <250927.c1691472768@nixpkgs.nixlore.dev>
In-Reply-To: <250927@nixpkgs.nixlore.dev>
References: <250927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250927#issuecomment-1691472768
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never seen these errors, but I think we need torch with cuda for the inputs.
We can use torch.cudaPackages to get the same cuda packages as torch.
https://github.com/NixOS/nixpkgs/blob/b85ed9dcbf187b909ef7964774f8847d554fab3b/pkgs/development/python-modules/torch/default.nix#L402-L403
