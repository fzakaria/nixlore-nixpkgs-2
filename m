From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: publicsuffix-list /build/file: No such file or directory
Date: Mon, 01 Aug 2022 15:24:58 +0000
Message-ID: <178825.c1201349690@nixpkgs.nixlore.dev>
In-Reply-To: <178825@nixpkgs.nixlore.dev>
References: <178825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178825#issuecomment-1201349690
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> Can't reproduce with current master:
> 
> ```
> $ git checkout 7945cf18f6a65c53d4d6130c988935451ca26cf0
> $ nix-build -A publicsuffix-list
> /nix/store/4nhcx0ndfa374cgvi6x9sg73prmxmc04-publicsuffix-list-2021-09-03
> ```

no output to indicate that it actually tried to build rather than download from cache. can you try again with `--check`
