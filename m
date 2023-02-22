From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Wed, 22 Feb 2023 09:21:15 +0000
Message-ID: <217205.c1439682036@nixpkgs.nixlore.dev>
In-Reply-To: <217205@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#issuecomment-1439682036
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, when system-level `programs.zsh
enable` is not set, this patch makes environment variables set in users' .zshenv not be overridden by the system-level ones.
