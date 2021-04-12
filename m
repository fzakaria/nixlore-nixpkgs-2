From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Buck versions don't match
Date: Mon, 12 Apr 2021 18:17:31 +0000
Message-ID: <119224.c818024204@nixpkgs.nixlore.dev>
In-Reply-To: <119224@nixpkgs.nixlore.dev>
References: <119224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119224#issuecomment-818024204
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buck now generates a hash for build outputs
```
$ tree -L 2 ./buck-out/gen/
./buck-out/gen/
└── ce9b6f2e
    ├── assets
    ├── config
    ├── programs
    ├── py
    ├── python-dsl
    ├── src
    ├── src-gen
    └── third-party
    ```
