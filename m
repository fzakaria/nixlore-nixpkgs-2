From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Mon, 14 Nov 2022 11:08:02 +0000
Message-ID: <201135.c1313505966@nixpkgs.nixlore.dev>
In-Reply-To: <201135@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#issuecomment-1313505966
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blind fix for the macOS issue:

```
    buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];
```
