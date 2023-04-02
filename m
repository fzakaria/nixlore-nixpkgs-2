From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Sun, 02 Apr 2023 07:38:49 +0000
Message-ID: <217233.c1493255859@nixpkgs.nixlore.dev>
In-Reply-To: <217233@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#issuecomment-1493255859
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I committed your change, thank you so much!

~~Now I'm investigating an error about `homeless-shelter` in the `cargoInstallHook`.~~ Solved it with `HOME = "$TMPDIR";`. I am not sure what this affects but since it failed after the test stage I'd say it's fine.

I couldn't find you among the maintainers file @examosa otherwise I would have added you as well.

Here's the output:
```
~/private/nixpkgs on add-volta
❯ tree result
result
├── bin
│   ├── volta
│   ├── volta-migrate
│   └── volta-shim
└── share
    ├── bash-completion
    │   └── completions
    │       └── volta.bash
    ├── fish
    │   └── vendor_completions.d
    │       └── volta.fish
    └── zsh
        └── site-functions
            └── _volta
```
