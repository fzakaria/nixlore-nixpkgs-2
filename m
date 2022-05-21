From: "lambda-mike" <lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.10.0 -> 0.10.1
Date: Sat, 21 May 2022 15:45:49 +0000
Message-ID: <162289.c1133658425@nixpkgs.nixlore.dev>
In-Reply-To: <162289@nixpkgs.nixlore.dev>
References: <162289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162289#issuecomment-1133658425
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, `alacritty` failing with the error:

```
Error: Error creating GL context; Received multiple errors. Errors: `[OsError("Could not create EGL display object"), OsError("`glXQueryExtensionsString` found no glX extensions")]`
```

I'm on home-manager with nixpkgs pinned to:

```
    "nixpkgs-unstable": {
        "branch": "nixpkgs-unstable",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "52dc75a4fee3fdbcb792cb6fba009876b912bfe0",
        "sha256": "1mc7qncf38agvyd589akch0war71gx5xwfli9lh046xqsqsbhhl0",
        ...
    }
```

Interestingly it worked on older nixpkgs with the same `alacritty` version 0.10.1:

```
        "rev": "e9545762b032559c27d8ec9141ed63ceca1aa1ac",
        "sha256": "1v819ax9yznj95q8yw2ddzkdcjp8psqznygxjbmrjv7fadmyv0h1",

```
