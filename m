From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp: 1.2.4 -> 1.2.7
Date: Wed, 30 Jun 2021 17:31:57 +0000
Message-ID: <128448.c871597215@nixpkgs.nixlore.dev>
In-Reply-To: <128448@nixpkgs.nixlore.dev>
References: <128448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128448#issuecomment-871597215
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @maxeaubrey, I think this contribution could be reopened targeting `staging` for stabilization. ( https://nixos.org/manual/nixpkgs/stable/#submitting-changes-commit-policy )

![image](https://user-images.githubusercontent.com/303897/124005416-a7e82080-d99e-11eb-81fd-15a3da93e29b.png)

Though, from testing this change was causing a linux kernel build issue so that should probably be addressed before merging into `staging`. (I used `sudo nixos-rebuild -I nixpkgs="$PWD" boot`) Not sure what is causing the `libsoup` propagation issues, will try to take a look today.
