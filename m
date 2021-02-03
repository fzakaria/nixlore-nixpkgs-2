From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rebar3: 3.12.0 -> 3.14.2
Date: Wed, 03 Feb 2021 03:24:09 +0000
Message-ID: <111667.r581974119@nixpkgs.nixlore.dev>
In-Reply-To: <111667@nixpkgs.nixlore.dev>
References: <111667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111667#pullrequestreview-581974119
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Tested locally with nix flake:
``` console
$ nix shell 'github:nixos/nixpkgs/1437c979e3911eb2768b6672c388543b9a0faf1c#rebar3'

$ rebar3 --version
rebar 3.14.2 on Erlang/OTP 22 Erts 10.7
```

Reviewed-by: berbiche <berbiche@users.noreply.github.com>
