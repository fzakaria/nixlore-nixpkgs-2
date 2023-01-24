From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs: GitHub login is broken
Date: Tue, 24 Jan 2023 22:07:48 +0000
Message-ID: <207855.c1402755666@nixpkgs.nixlore.dev>
In-Reply-To: <207855@nixpkgs.nixlore.dev>
References: <207855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207855#issuecomment-1402755666
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see the issue happening with a range of commands executed from the VSCode integrated terminal running `bash`.

Enabling `set -x` shows the issue is repeadetly triggered by
```
++++ /nix/store/9s2g6srlxnqzzclj017jf2hjcnay7dcy-vte-0.68.0/libexec/vte-urlencode-cwd
*** stack smashing detected ***: terminated
```

The overall output is rather lenghty, the particular line can be found at line 32 of [this gist](https://gist.github.com/dantefromhell/256669eb96772f90946af00712e1167b#file-gistfile1-txt-L32)
