From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-sayura: init at 5.0.8
Date: Fri, 11 Aug 2023 01:19:39 +0000
Message-ID: <248318.r1572906051@nixpkgs.nixlore.dev>
In-Reply-To: <248318@nixpkgs.nixlore.dev>
References: <248318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248318#pullrequestreview-1572906051
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with following commands:
```
nix build --impure --expr 'with (builtins.getFlake "/home/vonfry/repos/nixpkgs").legacyPackages.x86_64-linux; fcitx5-with-addons.override { addons = [ fcitx5-sayura ]; }'
fcitx5 -r
fcitx5-configtool # add sayura

# now it worked
```

~~`nix build '.#nixosTests.fcitx5'` also successes on my machine now.~~

Reviewed-by: Vonfry <Vonfry@users.noreply.github.com>
