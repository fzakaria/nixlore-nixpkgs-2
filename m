From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Wed, 14 Dec 2022 11:09:32 +0000
Message-ID: <205190.r1217262840@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#pullrequestreview-1217262840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One final thing is directory organization. Right now the files are a bit strewn about. The following would be more coherent.

- `lib`
  - `path`
    - `path.nix` or `lib.nix` or `default.nix`
    - `design.md`
    - `tests`
      - `path.sh`
      - `shell.nix`
      - ...

It seems that `lib/tests/release.nix` already copies all of `lib`, so that move shouldn't be a problem.
