From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: 1.8.23 -> 1.9.0
Date: Thu, 25 Feb 2021 08:06:38 +0000
Message-ID: <114308.c785703396@nixpkgs.nixlore.dev>
In-Reply-To: <114308@nixpkgs.nixlore.dev>
References: <114308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114308#issuecomment-785703396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that the tests are running into a timeout. For me, `test udp_tunnel` seems to be the problem.

```bash
[1/2/4 built, 0.0 MiB DL] building shadowsocks-rust-1.9.0 (checkPhase): test udp_tunnel ... test udp_tunnel has been running for over 60 seconds
```
