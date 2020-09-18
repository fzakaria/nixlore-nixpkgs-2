From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add nodePackages vega-cli and vega-lite
Date: Fri, 18 Sep 2020 22:10:51 +0000
Message-ID: <97908.c695108697@nixpkgs.nixlore.dev>
In-Reply-To: <97908@nixpkgs.nixlore.dev>
References: <97908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97908#issuecomment-695108697
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I have rebased and regenerated node-packages.nix for the two relevant commits. Maybe I didn't understand if you wanted to do anything else. Let me know!

In case there are conflicts again, this can be rebased from the nodePackages folder with:

```
git fetch
git rebase origin/master
git checkout --theirs node-packages.nix
./generate.sh
git add .
git rebase --continue
git checkout --theirs node-packages.nix
./generate.sh
git add .
git rebase --continue
```

(takes ~2h on my machine)
