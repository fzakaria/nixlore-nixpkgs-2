From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Wed, 04 May 2022 21:51:22 +0000
Message-ID: <169193.c1117969271@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1117969271
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was unclear about what I mean by a regression. It is a regression, I won't argue that and I don't think anyone else will.
I meant that this is not a regression that users will experience when switching from 21.11 to 22.05. A user who upgrades won't experience this as a new issue.
This is not an argument that we should ignore this issue or that it's not important, but I don't think blocking the release makes sense since this is already a problem on 21.11.
