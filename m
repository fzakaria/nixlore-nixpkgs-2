From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: Adjust Go tags to dynamically link against sqlite
Date: Wed, 22 Mar 2023 11:37:48 +0000
Message-ID: <222339.c1479402023@nixpkgs.nixlore.dev>
In-Reply-To: <222339@nixpkgs.nixlore.dev>
References: <222339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222339#issuecomment-1479402023
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix run nixpkgs#nixpkgs-review -- pr --print-result 222339
```
Result of `nixpkgs-review pr 222339` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- k3s (k3s_1_26)
- k3s_1_23
- k3s_1_24
- k3s_1_25

------------------------------

Dynamically linking against sqlite makes sense to me, lgtm
