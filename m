From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Mon, 19 Apr 2021 20:02:20 +0000
Message-ID: <119852.c822747332@nixpkgs.nixlore.dev>
In-Reply-To: <119852@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#issuecomment-822747332
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the completions were being installed properly before, then they're broken now.

```
Executing cargoInstallHook
Cannot open config file
 ↳ No such file or directory (os error 2)
Cannot open config file
 ↳ No such file or directory (os error 2)
Cannot open config file
 ↳ No such file or directory (os error 2)
Finished cargoInstallHook
```

```
[nix-shell:~/.cache/nixpkgs-review/pr-119852]$ ll results/himalaya/share/bash-completion/completions/himalaya.bash 
-r--r--r-- 1 root root 0 Jan  1  1970 results/himalaya/share/bash-completion/completions/himalaya.bash
```
