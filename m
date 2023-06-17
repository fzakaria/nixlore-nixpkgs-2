From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-manager: init at 2.1.2
Date: Sat, 17 Jun 2023 04:39:33 +0000
Message-ID: <236850.c1595620521@nixpkgs.nixlore.dev>
In-Reply-To: <236850@nixpkgs.nixlore.dev>
References: <236850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236850#issuecomment-1595620521
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building on NixOS x86_64-linux, successfully builds. Diagnostic command runs successfully and was able to test the GUI popup for a credential via `git send-email`. LGTM. 

```
/nix/store/ryskig8s0zgipr1l5lp36mg2kicf4mwh-git-credential-manager-2.1.2/bin/git-credential-manager diagnose
Running diagnostics...

 [ OK ] Environment
 [ OK ] File system
 [ OK ] Networking
 [ OK ] Git
 [ OK ] Credential storage
 [ OK ] Microsoft authentication (AAD/MSA)
 [ OK ] GitHub API

Diagnostic summary: 7 passed, 0 skipped, 0 failed.
```
