From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build
Date: Wed, 25 Jan 2023 02:30:42 +0000
Message-ID: <212475.c1403013256@nixpkgs.nixlore.dev>
In-Reply-To: <212475@nixpkgs.nixlore.dev>
References: <212475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212475#issuecomment-1403013256
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: Not a merge blocker since the change *should be* fine, I am curious why a `fix build` patch suddenly needed? Since I cannot find an error log on [hydra](https://hydra.nixos.org/job/nixpkgs/trunk/webkitgtk_4_1.x86_64-linux), can you provide the last ~100 lines of the full log (or link to related PR/hydra build)? Specifically, are you getting

```
error: comparison of integer expressions of different signedness ...
...
...
... some/all warnings being treated as errors
```

or are you getting

```
warning: comparison of integer expressions of different signedness ...
```
