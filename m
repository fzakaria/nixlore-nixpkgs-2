From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.38.0 -> 1.39.1
Date: Sat, 10 Dec 2022 17:44:02 +0000
Message-ID: <205429.r1212594352@nixpkgs.nixlore.dev>
In-Reply-To: <205429@nixpkgs.nixlore.dev>
References: <205429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205429#pullrequestreview-1212594352
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build

##### Possible improvements

##### Comments

LGTM, but I don't have a lot of experience reviewing. Tested the `poetry` executable via:

```sh
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 205429"
```

Reviewed-by: Parasrah <Parasrah@users.noreply.github.com>
