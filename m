From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing/adding python27 derivations
Date: Fri, 31 Jul 2020 17:27:34 +0000
Message-ID: <93978.r459340445@nixpkgs.nixlore.dev>
In-Reply-To: <93978@nixpkgs.nixlore.dev>
References: <93978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93978#pullrequestreview-459340445
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To comply with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) please have the commit messages name be of the format
```
<pkg-name>: <subject-line>
```
for more examples, please look at https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

please split up the changes into a commit to package affected. having a single large commit makes it difficult to discern what change potentially caused a regression. Also makes cherry-picking between branches very difficult.
