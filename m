From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 10 May 2021 13:30:06 +0000
Message-ID: <122068.c836701995@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-836701995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest pieces right now are:
- https://hydra.nixos.org/build/142677587 https://hydra.nixos.org/build/142643026  python39 on x86_64-darwin @FRidh @copumpkin 
  - Might need to bump the apple-sdk to 10.14 according to https://github.com/JuliaPackaging/BinaryBuilder.jl/issues/393#issuecomment-580509300
- https://hydra.nixos.org/build/142720978 ruby2.7.3 on x86_64-darwin @marsam
