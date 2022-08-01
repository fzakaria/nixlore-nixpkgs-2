From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building curl 7.83.1
Date: Mon, 01 Aug 2022 13:03:51 +0000
Message-ID: <180123.c1201174138@nixpkgs.nixlore.dev>
In-Reply-To: <180123@nixpkgs.nixlore.dev>
References: <180123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180123#issuecomment-1201174138
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with current master:
```shell_session
$ git checkout 7945cf18f6a65c53d4d6130c988935451ca26cf0
$ nix-build -A pkgsStatic.curl
/nix/store/y4kjzncwfj3vd8n026m1bg2rljv5nrg3-curl-static-x86_64-unknown-linux-musl-7.84.0-bin
```
