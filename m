From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 04:10:05 +0000
Message-ID: <100085.c706483748@nixpkgs.nixlore.dev>
In-Reply-To: <100085@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#issuecomment-706483748
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of running the `mira` executable.
```
$ ./result/bin/mira 
fatal error: miralib version 2.066 not found
found%                        
```

When I perform `cd $(mktemp -d) && unpackPhase && genericBuild` in a Nix shell, it runs fine. Not sure what could be causing the issue.
