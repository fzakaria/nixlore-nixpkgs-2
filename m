From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 19:09:51 +0000
Message-ID: <99968.c721321826@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-721321826
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did, I was asking more about how this should be exposed in nixpkgs.

Currently the PR is replacing the existing vscode/vscodium, but there's still some regressions due to how our current buildFHSUserEnvBubblewrap is called. And I was wondering if we should just provide a "new" attr, so that people using the previous workflow aren't "suddenly" broken.
