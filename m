From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: 1.176.0 -> 1.183.0
Date: Sat, 26 Nov 2022 10:06:53 +0000
Message-ID: <202881.c1328018378@nixpkgs.nixlore.dev>
In-Reply-To: <202881@nixpkgs.nixlore.dev>
References: <202881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202881#issuecomment-1328018378
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Alexey-T Could you please look at:
```
cudatext> atsynedit.pas(10271) Fatal: (10026) There were 1 errors compiling module, stopping
cudatext> Fatal: (1018) Compilation aborted
cudatext> Error: /nix/store/fs6wwxcn6y2zlq21gz360hpkbzr8xhf3-fpc-3.2.2/bin/ppcx64 returned an error exitcode
cudatext> Error: (lazarus) Compile package atsynedit_package 2.10: stopped with exit code 1
cudatext> Error: (lazbuild) atsynedit_package 2.10 compilation failed
```
Any ideas? Qt build is fine, but Gtk build is broken.
