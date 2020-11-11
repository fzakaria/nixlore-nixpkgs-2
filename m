From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.3.0
Date: Wed, 11 Nov 2020 19:28:23 +0000
Message-ID: <102466.c725616094@nixpkgs.nixlore.dev>
In-Reply-To: <102466@nixpkgs.nixlore.dev>
References: <102466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102466#issuecomment-725616094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/102466#issuecomment-721242731 @SuperSandro2000 remarked that the tests are not working on Darwin, because their sandbox is somewhat limited. I then proposed to add

```nix
  doCheck = !stdenv.isDarwin
```

which conditionally enables the tests on every platform but Darwin.
