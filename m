From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: fix tests
Date: Sun, 10 Jul 2022 01:09:02 +0000
Message-ID: <167724.c1179632167@nixpkgs.nixlore.dev>
In-Reply-To: <167724@nixpkgs.nixlore.dev>
References: <167724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167724#issuecomment-1179632167
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed.
```
2022/07/10 01:06:43 killing shell: 8223
--- PASS: TestAttachDetach (0.31s)
=== RUN   TestUpdateReplace
--- PASS: TestUpdateReplace (0.05s)
=== RUN   TestUpdateMerge
--- PASS: TestUpdateMerge (0.08s)
=== RUN   TestUpdateNoChange
--- PASS: TestUpdateNoChange (0.05s)
=== RUN   TestUpdateBroken
--- PASS: TestUpdateBroken (0.03s)
FAIL
FAIL    github.com/dim-an/cod/test      1.179s
FAIL
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220708.b39924f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
```
