From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nebula: don't run as root; add relay support
Date: Sun, 29 Jan 2023 08:59:37 +0000
Message-ID: <208189.c1407603408@nixpkgs.nixlore.dev>
In-Reply-To: <208189@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189#issuecomment-1407603408
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sure doesn't make sense:

https://logs.nix.ci/?key=nixos/nixpkgs.208189&attempt_id=ae2736b3-a68f-44cd-9883-eebf79ddf1d0

```
Exception: command `nebula-cert sign -ca-crt /etc/nebula/ca.crt -ca-key /etc/nebula/ca.key -name "allowAny" -groups "allowAny" -ip "10.0.100.2/24" -in-pub /tmp/allowAny.pub -out-crt /tmp/allowAny.crt` failed (exit code 1)

lighthouse: must succeed: nebula-cert sign -ca-crt /etc/nebula/ca.crt -ca-key /etc/nebula/ca.key -name "allowAny" -groups "allowAny" -ip "10.0.100.2/24" -in-pub /tmp/allowAny.pub -out-crt /tmp/allowAny.crt
lighthouse # Error: error while reading in-pub: open /tmp/allowAny.pub: no such file or directory
```
