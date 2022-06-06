From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yersinia: add -fcommon workaround
Date: Mon, 06 Jun 2022 07:26:20 +0000
Message-ID: <176461.c1147136165@nixpkgs.nixlore.dev>
In-Reply-To: <176461@nixpkgs.nixlore.dev>
References: <176461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176461#issuecomment-1147136165
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a flake and not a regression: https://hydra.nixos.org/eval/1765872?filter=yersinia&compare=1765786&full=. I suspect it's a pre-`aarch64` configure. Will try to add autoconf hook.
