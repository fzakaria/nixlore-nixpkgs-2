From: "samm81" <samm81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Sat, 27 Nov 2021 04:08:13 +0000
Message-ID: <112921.c980498079@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-980498079
X-GitHub-Login: samm81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nessdoor thank you for getting back to me so quickly - I downloaded and applied the patch, but am not sure where the entry point to the build is - `find . | grep \.nix' gives:

```
./nix/node/nixpkgs_node.nix
./nix/rust/rustenv.nix
./nixpkgs-tools.nix
````

none of which look like entry points
