From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalameta.metals: 1.9.7->1.9.10
Date: Tue, 22 Dec 2020 09:07:17 +0000
Message-ID: <107340.c749433525@nixpkgs.nixlore.dev>
In-Reply-To: <107340@nixpkgs.nixlore.dev>
References: <107340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107340#issuecomment-749433525
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems this did the trick:
```nix
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix { }' -A scalameta.metals
```
then symlinking in manually. Tested the plugin now, it works as expected.
