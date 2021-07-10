From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-translator: 1.36.0 -> 1.37.0 | aws-sam-cli: 1.23.0 -> 1.26.0
Date: Sat, 10 Jul 2021 07:12:48 +0000
Message-ID: <129820.c877585088@nixpkgs.nixlore.dev>
In-Reply-To: <129820@nixpkgs.nixlore.dev>
References: <129820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129820#issuecomment-877585088
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops

issue solved with
```
git remote add upstream https://github.com/NixOS/nixpkgs.git
git fetch upstream
git rebase \
--onto="$(git merge-base upstream/master upstream/staging)" \
"HEAD~$(git rev-list --count HEAD ^master)"
```
