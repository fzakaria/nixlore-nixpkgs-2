From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 05:41:43 +0000
Message-ID: <91464.c649981987@nixpkgs.nixlore.dev>
In-Reply-To: <91464@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#issuecomment-649981987
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to fix up the history, you can do:
```
git reset HEAD~11
git add maintainers
git commit -m "maintainers: add drfacepalm"
git add pkgs
git commit -m "pythonPackages.frameioclient: init at 0.7.5"
git push ... ... --force
```
