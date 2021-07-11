From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill: init at 0.2.1
Date: Sun, 11 Jul 2021 03:24:37 +0000
Message-ID: <129881.c877735092@nixpkgs.nixlore.dev>
In-Reply-To: <129881@nixpkgs.nixlore.dev>
References: <129881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129881#issuecomment-877735092
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129881` at 385f98b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quill

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/security/quill/default.nix:4:3:
```
  |
4 |   name = "quill-${version}";
  |   ^
```
Near pkgs/tools/security/quill/default.nix:5:3:
```
  |
5 |   version = "0.2.1";
  |   ^
```
