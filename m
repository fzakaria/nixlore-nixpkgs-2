From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Sat, 30 Jul 2022 16:30:24 +0000
Message-ID: <113317.c1200247646@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-1200247646
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce your problem. On my checkout I run
```
nix build -f default.nix pkgs.postrunner
result/bin/postrunner --version
1.0.5
result/bin/postrunner version
ERROR: Unknown command 'version'. See 'postrunner -h' for more information.
```
