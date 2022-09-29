From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: 1.25.0+k3s1 -> 1.25.2+k3s1
Date: Thu, 29 Sep 2022 05:59:31 +0000
Message-ID: <193376.r1124667916@nixpkgs.nixlore.dev>
In-Reply-To: <193376@nixpkgs.nixlore.dev>
References: <193376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193376#pullrequestreview-1124667916
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff LGTM, but tests are failing.

Could you please take a look?

```
server # [  892.320393] k3s[5715]: time="2022-09-28T19:37:15Z" level=fatal msg="no-deploy flag is deprecated. Use --disable instead."
machine # [  892.345471] k3s[5801]: time="2022-09-28T19:37:15Z" level=fatal msg="no-deploy flag is deprecated. Use --disable instead."
```

https://logs.nix.ci/?key=nixos/nixpkgs.193376&attempt_id=e13cba6c-e4a0-4f81-90ac-0541ff5505fa
