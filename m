From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emplace: 1.4.0 -> 1.4.1
Date: Wed, 24 Mar 2021 14:13:48 +0000
Message-ID: <117431.r619770139@nixpkgs.nixlore.dev>
In-Reply-To: <117431@nixpkgs.nixlore.dev>
References: <117431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117431#pullrequestreview-619770139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117431#issuecomment-805855227)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117431]$ ./results/emplace/bin/emplace init bash

emplace_postexec_invoke_exec () {
    # quit when the previous command failed
    [ -z "$?" ] && exit $?

    local hist=`history 1`
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
