From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Wed, 10 Apr 2024 08:30:29 +0000
Message-ID: <223144.c2046900475@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#issuecomment-2046900475
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry about this PR being delayed for so long.

Maybe we could workaround the lack of postBuild/postInstall by placing things inside `derivationArgs.preCheck`, probably with a comment block that says
```nix
# Argbash generation steps.
# Workaround the lack of post-text-file-writing phases using `derivationArgs.preCheck`.
```
