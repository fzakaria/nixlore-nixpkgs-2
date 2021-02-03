From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rebar3: 3.12.0 -> 3.14.2
Date: Wed, 03 Feb 2021 07:09:55 +0000
Message-ID: <111667.c772288728@nixpkgs.nixlore.dev>
In-Reply-To: <111667@nixpkgs.nixlore.dev>
References: <111667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111667#issuecomment-772288728
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here
```
[~/code/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 111667"
...
3 packages built:
lfe rebar3 relxExe
...
[nix-shell:~/.cache/nixpkgs-review/pr-111667]$ ./results/rebar3/bin/rebar3 --version
rebar 3.14.2 on Erlang/OTP 22 Erts 10.7
```
