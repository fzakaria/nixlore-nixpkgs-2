From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarsi: init at 0.1.0
Date: Sat, 22 Apr 2023 11:51:53 +0000
Message-ID: <227597.c1518624708@nixpkgs.nixlore.dev>
In-Reply-To: <227597@nixpkgs.nixlore.dev>
References: <227597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227597#issuecomment-1518624708
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(warning, i'm a totaly noob) 

You have lint errors (Check this [link](https://github.com/NixOS/nixpkgs/actions/runs/4772557910/jobs/8485132879?pr=227597))

You can manually run the linter like this : 
```bash
echo "pkgs/tools/misc/yarsi/default.nix maintainers/maintainer-list.nix" | nix-shell -p editorconfig-checker --run 'xargs -r editorconfig-checker -disable-indent-size'
```
