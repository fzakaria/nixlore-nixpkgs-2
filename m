From: "LiquidZulu" <LiquidZulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Fri, 16 Jun 2023 16:58:24 +0000
Message-ID: <237938.c1594983234@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1594983234
X-GitHub-Login: LiquidZulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that fixed it, thank you. It also fixed a completely unrelated issue I have been having from the same cause. I removed all of the nix profile packages and it is working now.
