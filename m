From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Tue, 25 Aug 2020 22:36:35 +0000
Message-ID: <95870.c680303261@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-680303261
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, I am not too sure about what you are asking by "should"...

It seems to "work" already (applications available in the shell); Although, I never used `pwntools` using the CLI.
```
$ nix-shell -p 'python.withPackages(ps: with ps; [ pwntools ])'
[nix-shell:~/Workspace/tools/nixpkgs]$ pwn -h
usage: pwn [-h] {asm,checksec,constgrep,cyclic,debug,disasm,disablenx,elfdiff,elfpatch,errno,hex,phd,pwnstrip,scramble,shellcraft,template,unhex,update} ...

Pwntools Command-line Interface
[...]
```

If you mean "should we make it cleaner", I am afraid I don't have enough knowledge of `nixpkgs` to answer...

> ~it would also prevent the propagation of python packages into an environment~

~Could you explain what that means?~
(edit) I asked some questions on IRC: https://logs.nix.samueldr.com/nixos/2020-08-25#1598395571-1598395152 , and got some help :slightly_smiling_face:
