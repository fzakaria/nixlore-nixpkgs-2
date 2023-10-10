From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {indent,chayang}: Use depsBuildBuild instead of pkgsBuildBuild
Date: Tue, 10 Oct 2023 09:07:54 +0000
Message-ID: <260175.c1754776147@nixpkgs.nixlore.dev>
In-Reply-To: <260175@nixpkgs.nixlore.dev>
References: <260175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260175#issuecomment-1754776147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would probably be good to check whether these are actually needed — if they've been silently ignored all this time, maybe these dependencies weren't necessary in the first place?
