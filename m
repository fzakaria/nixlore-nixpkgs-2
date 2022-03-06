From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commitizen: 2.20.4 -> 2.21.2
Date: Sun, 06 Mar 2022 22:34:35 +0000
Message-ID: <161408.c1060052544@nixpkgs.nixlore.dev>
In-Reply-To: <161408@nixpkgs.nixlore.dev>
References: <161408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161408#issuecomment-1060052544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/v7mfclm8q2z5zaak9fbw0ispaw92iiix-source.drv':
         specified: sha256-ZFKUG8dE1hpWPGitdQlYeBSzWn3LPR7VGWsuq1Le5OQ=
            got:    sha256-SSCQa5Ibk0qiHvt4+9gkHhxrzvzU6IJMj9zHgWyZgpk=
error: 1 dependencies of derivation '/nix/store/gn9b6xavs9yhab3svppyxahvrqxqgqj0-commitizen-2.21.2.drv' failed to build
```

Fixed in 6c7a101895a
