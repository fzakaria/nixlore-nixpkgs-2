From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Sat, 11 Sep 2021 13:45:43 +0000
Message-ID: <136897.c917410318@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-917410318
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still have to split the maintainers-list.nix file to its own commit

```bash
git rebase -i HEAD~1
# mark the commit as 'edit'

git reset HEAD^
git add maintainers/maintainer-list.nix
git commit -m "maintainers: add pshirshov"
git add pkgs
git commit -m 'dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2'
git rebase --continue
git push --force
```
