From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Fri, 03 Feb 2023 10:06:40 +0000
Message-ID: <189504.c1415571728@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1415571728
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using qtcreator 9 is as simple as

```sh
cd ~/src
git clone --depth 1 https://github.com/NixOS/nixpkgs
cd nixpkgs
nix-shell -p nixpkgs-review
nixpkgs-review pr 189504
qtcreator
```

getting it merged into nixpkgs is harder. if that is your goal, you could ...

test qtcreator (basic functions, plugins, ...) and post your results here

ping some nixpkgs maintainers or post in https://discourse.nixos.org/t/prs-ready-for-review/3032
