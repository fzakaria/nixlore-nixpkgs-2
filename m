From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nplusone and pytest-pythonpath Python packages
Date: Wed, 05 Aug 2020 04:06:14 +0000
Message-ID: <94054.r461324912@nixpkgs.nixlore.dev>
In-Reply-To: <94054@nixpkgs.nixlore.dev>
References: <94054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94054#pullrequestreview-461324912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit message name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

in your case, the commit message should be:
```
pythonPackages.pytest-pythonpath: init at 0.7.3
pythonPackages.nplusone: init at 1.0.0 
```
you can use `git rebase -i` to re-order and squash the commits in the correct order
