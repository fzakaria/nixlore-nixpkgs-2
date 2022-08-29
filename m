From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.icontract: enable deal test, python3Packages.pyschemes: fix python3.10 compatibility
Date: Mon, 29 Aug 2022 20:22:46 +0000
Message-ID: <188851.c1230821352@nixpkgs.nixlore.dev>
In-Reply-To: <188851@nixpkgs.nixlore.dev>
References: <188851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188851#issuecomment-1230821352
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry to note that one last thing. We usually split changes into seperate commits. In this case we would have three commits:
``` 
python3Packages.deal: Remove unneeded dependencies
python3Packages.icontract: Enable more tests
python3Packages.pyschemes: Enable python 3.10
```
I hope this is not too much work, but it would help a lot for the readability of the PR
