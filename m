From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chia: 1.2.10 -> 1.2.11
Date: Tue, 16 Nov 2021 18:37:20 +0000
Message-ID: <144733.c970558573@nixpkgs.nixlore.dev>
In-Reply-To: <144733@nixpkgs.nixlore.dev>
References: <144733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144733#issuecomment-970558573
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error only occurs in `nixpkgs-review` because `PYTHONPATH` injects the 3.8 modules. `env PYTHONPATH= chia` succeeds, and my production setup has been running this derivation for a week without this issue manifesting. @Atemu are you ok with handwaving this for now?
