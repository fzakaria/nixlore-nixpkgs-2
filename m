From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 8.2.0 -> 8.2.1 and fix build failure
Date: Wed, 31 May 2023 09:30:36 +0000
Message-ID: <235043.c1569833435@nixpkgs.nixlore.dev>
In-Reply-To: <235043@nixpkgs.nixlore.dev>
References: <235043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235043#issuecomment-1569833435
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested built binary by importing some test vector data and looks OK (there are some things to fix/improve, but they are not related to this PR)

```
nix-build -A grass
./result/bin/grass
```

![screen-imincik-2023-05-31-11:03:54](https://github.com/NixOS/nixpkgs/assets/476346/353298ff-23c3-4ce1-be18-796a62f17450)
