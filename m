From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 08 Feb 2021 15:31:04 +0000
Message-ID: <112095.c775230780@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-775230780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.x86_64-darwin` fails with this peculiar log output:

```
output '/nix/store/hd0fxaykxgp3a8bc3ia17n18zsb06fbd-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/2q831bygr0ddkjk4bgix42ym9ha1jpmm-bootstrap-stage0-clang
  /nix/store/6jysbyhc43sjvfiyh1bpvi1n3zbz212r-bootstrap-tools
```

What is going on there? Issue tracked in #112417.
