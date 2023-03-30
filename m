From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.38.2 -> 1.38.3
Date: Thu, 30 Mar 2023 08:18:51 +0000
Message-ID: <223841.c1489889810@nixpkgs.nixlore.dev>
In-Reply-To: <223841@nixpkgs.nixlore.dev>
References: <223841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223841#issuecomment-1489889810
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should replace `makeWrapper` with `makeBinaryWrapper` .

There's a couple of PR about that:
- https://github.com/NixOS/nixpkgs/pull/210228
- https://github.com/NixOS/nixpkgs/pull/192653
- https://github.com/NixOS/nixpkgs/pull/217715
