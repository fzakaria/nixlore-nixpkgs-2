From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-svn
Date: Fri, 16 Jul 2021 18:31:50 +0000
Message-ID: <130381.c881639435@nixpkgs.nixlore.dev>
In-Reply-To: <130381@nixpkgs.nixlore.dev>
References: <130381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130381#issuecomment-881639435
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose (haven't tested it):
```
nix-env --install --from-expression 'git.override { svnSupport = true; }'
```
https://nixos.org/manual/nix/unstable/command-ref/nix-env.html
