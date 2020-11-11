From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: added qtbase in mkDerivation
Date: Wed, 11 Nov 2020 07:27:14 +0000
Message-ID: <103094.r527923361@nixpkgs.nixlore.dev>
In-Reply-To: <103094@nixpkgs.nixlore.dev>
References: <103094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103094#pullrequestreview-527923361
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
krusader: add qtbase
```
this can be done with:
```
git commit --amend
# edit subject line
git push ... ... --force
```
