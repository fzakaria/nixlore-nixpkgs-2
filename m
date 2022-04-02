From: "williballenthin" <williballenthin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.37.2 -> 3.38.0
Date: Sat, 02 Apr 2022 19:49:04 +0000
Message-ID: <166960.c1086710725@nixpkgs.nixlore.dev>
In-Reply-To: <166960@nixpkgs.nixlore.dev>
References: <166960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166960#issuecomment-1086710725
X-GitHub-Login: williballenthin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried to touch/update any core nixpkg like sqlite before. I'm just copying what I've seen done before in the git logs for sqlite. Please let me know if there are further steps I should be taking.

I'm currently running `nixpkgs-review`. I'm not sure if it will/won't take a long time due to the number of packages that depend on sqlite.


```console
$ nix-env --option system aarch64-darwin -f /Users/user/.cache/nixpkgs-review/rev-7e387dd41d831e58e7d5b1fcdef1795227695525/nixpkgs -qaP --xml --out-path --show-trace --meta
17996 packages updated:
0verkill-unstable 1password-cli 20kly 2bwm 2fa 3mux [...]
```
