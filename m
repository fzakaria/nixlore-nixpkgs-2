From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten platform flags special-case for aarch64-darwin
Date: Thu, 27 Apr 2023 21:58:41 +0000
Message-ID: <225328.c1526573436@nixpkgs.nixlore.dev>
In-Reply-To: <225328@nixpkgs.nixlore.dev>
References: <225328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225328#issuecomment-1526573436
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. This time I tested with

```
$ nix build .#gcc
```

not

```
$ nix run .#hello
```

🤦
