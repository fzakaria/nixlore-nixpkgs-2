From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fx: 30.1.0 -> 30.1.1
Date: Tue, 26 Sep 2023 11:36:59 +0000
Message-ID: <257326.c1735358674@nixpkgs.nixlore.dev>
In-Reply-To: <257326@nixpkgs.nixlore.dev>
References: <257326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257326#issuecomment-1735358674
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, It evaluates all json files in nixpkgs except one. `jq` also struggles with that file.

    fd \\.json$ nixpkgs/ -x bash -c 'fx {} . >/dev/null || echo {}'

Result of `nixpkgs-review pr 257326` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fx
