From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add tests
Date: Thu, 20 May 2021 16:02:47 +0000
Message-ID: <123802.c845248199@nixpkgs.nixlore.dev>
In-Reply-To: <123802@nixpkgs.nixlore.dev>
References: <123802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123802#issuecomment-845248199
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could try setting `HOME=.` for the /homeless-shelter test failures.

Tried:
```
   checkPhase = ''
    export HOME="."
    pytest --ignore tests/test_cli.py \
           --ignore tests/test_disk.py
   '';
```

Also errors: https://termbin.com/dqxi
