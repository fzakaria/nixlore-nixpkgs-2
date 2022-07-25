From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: set meta.mainProgram
Date: Mon, 25 Jul 2022 13:22:24 +0000
Message-ID: <182816.c1194042864@nixpkgs.nixlore.dev>
In-Reply-To: <182816@nixpkgs.nixlore.dev>
References: <182816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182816#issuecomment-1194042864
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be good if it could also set version if possible, then it wouldn't be necessary to pass version in `testers.testVersion`:

```
    tests.version = testers.testVersion {
      package = ...;
      version = (import ./gemset.nix).bolt.version;
    };
```
