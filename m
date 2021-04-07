From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Wed, 07 Apr 2021 11:29:45 +0000
Message-ID: <112928.c814837131@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-814837131
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [tom@tom:~/nixpkgs]$ nix-store --dump $(nix-build -A gcc10.cc) | md5sum
> aa08b5e886bdd673feb9767e5f9bee99  -
> ```

I'm arriving at `aa08b5e886bdd673feb9767e5f9bee99` as well when building from this pr (specifically a961aeadae1abcce472014e3d0d7d34f83fe7685) :tada:
