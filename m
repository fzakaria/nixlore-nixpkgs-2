From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.25.1 -> 3.25.2
Date: Fri, 17 Feb 2023 19:44:30 +0000
Message-ID: <215366.c1435151280@nixpkgs.nixlore.dev>
In-Reply-To: <215366@nixpkgs.nixlore.dev>
References: <215366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215366#issuecomment-1435151280
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming you already use the "nix-command" experimental feature:
```
$ nix hash to-sri --type sha256 0f10k506gdwygixsv7mcd6b3wjw6k8mgfpl4m78kagbm2gvh6g23
sha256-QzwD9xN1PTXRqYRe9yqahks+lmmsnq17fJ63Z0CZIDg=
```
That being said, what I always do is to replace the last four characters before the `=` by "aaaa" and wait for the hash mismatch to tell me the correct and nicely formatted hash :)
