From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.2.4 -> 4.2.5
Date: Sat, 23 Apr 2022 23:51:31 +0000
Message-ID: <170025.c1107667290@nixpkgs.nixlore.dev>
In-Reply-To: <170025@nixpkgs.nixlore.dev>
References: <170025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170025#issuecomment-1107667290
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how to update `redmine`:
```shell
cd ~/nixpkgs/pkgs/applications/version-management/redmine/
# update default.nix to new version number/hash
rm Gemfile Gemfile.lock gemset.nix
# copy Gemfile from new redmine version
# manually modify the database lines in Gemfile (diff the two files, it's obvious)
nix-shell -p bundix --run "bundix -l"
```
