From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: publicsuffix-list /build/file: No such file or directory
Date: Mon, 01 Aug 2022 13:04:57 +0000
Message-ID: <178825.c1201175435@nixpkgs.nixlore.dev>
In-Reply-To: <178825@nixpkgs.nixlore.dev>
References: <178825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178825#issuecomment-1201175435
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with current master:

```shell_session
$ git checkout 7945cf18f6a65c53d4d6130c988935451ca26cf0
$ nix-build -A publicsuffix-list
/nix/store/4nhcx0ndfa374cgvi6x9sg73prmxmc04-publicsuffix-list-2021-09-03
```
