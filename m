From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add fastai
Date: Wed, 15 Feb 2023 17:45:18 +0000
Message-ID: <215614.c1431764040@nixpkgs.nixlore.dev>
In-Reply-To: <215614@nixpkgs.nixlore.dev>
References: <215614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215614#issuecomment-1431764040
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this should be almost ready to go, but can you split the commit out into separate commits with the following commit messages:

```
maintainers.nix: add myself
python310Packages....: init at ...
... [rest of packages in some topological order]
python310Packages.fastai: init at 2.7.10
```
