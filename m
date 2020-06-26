From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 06:01:35 +0000
Message-ID: <91464.c649989189@nixpkgs.nixlore.dev>
In-Reply-To: <91464@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#issuecomment-649989189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks likes some other files got mixed up in there, try this:
```
git reset HEAD~2 # put the last two commits into unstaged
git add maintainers/
git commit -m "maintainers: add drfacepalm"
git add pkgs/top-level/python-packages.nix
git add pkgs/development/python-modules/frameioclient/
git commit -m "pythonPackages.frameioclient: init at 0.7.5"
git push ... ... --force

# optional if you want to clean up the accidental changes
git checkout .
```
