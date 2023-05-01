From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.huggingface-hub: 0.12.1 -> 0.14.1
Date: Mon, 01 May 2023 18:45:56 +0000
Message-ID: <229334.c1530063564@nixpkgs.nixlore.dev>
In-Reply-To: <229334@nixpkgs.nixlore.dev>
References: <229334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229334#issuecomment-1530063564
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything that depends on `huggingface-hub` that failed was already failing:
- dalle-mini: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.dalle-mini.x86_64-linux
- shap: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.shap.x86_64-linux
- timm: https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.timm.x86_64-linux
- vqgan-jax: (unfree package, but I verified this locally)
  ```
  ERROR: Could not find a version that satisfies the requirement orbax (from flax) (from versions: none)
  ERROR: No matching distribution found for orbax
  ```
