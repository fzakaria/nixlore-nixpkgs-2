From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: init at 0.4.6
Date: Sun, 01 Nov 2020 00:30:22 +0000
Message-ID: <102276.c720007155@nixpkgs.nixlore.dev>
In-Reply-To: <102276@nixpkgs.nixlore.dev>
References: <102276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102276#issuecomment-720007155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102276` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- upterm
```
PASS
ok      github.com/owenthereal/upterm/cmd/upterm/command        0.016s
time="2020-11-01T00:05:18Z" level=fatal msg="listen tcp 127.0.0.1:0: bind: operation not permitted"
FAIL    github.com/owenthereal/upterm/ftests    0.015s
FAIL
```
