From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: make patch urls reproducible
Date: Mon, 09 Oct 2023 06:12:26 +0000
Message-ID: <258431.c1752397006@nixpkgs.nixlore.dev>
In-Reply-To: <258431@nixpkgs.nixlore.dev>
References: <258431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258431#issuecomment-1752397006
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than my reviews it should be OK

We can instantly see the benefits of using reproducible url's :)

verified with
```sh
for attr in "paulstretch" "autotrace" "volnoti" "neomutt" "freenet" "vampire" "hub" "kodi" "docker" "arrpc" "openjpeg" "python311Packages.markdown-macros" "python311Packages.pympler" "python311Packages.rocket-errbot" "python311Packages.sqlalchemy-migrate" "python311Packages.udatetime" "orthorobot" "numatop" "pam_p11" "sacd" "ciel" "certmgr"; do nix build -f . "$attr.patches" --substituters ""; done
```
(there's definitely a better way to do that)
