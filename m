From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Sat, 19 Dec 2020 01:32:58 +0000
Message-ID: <105439.c748398632@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-748398632
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, bazel [3.7.2](https://github.com/bazelbuild/bazel/releases/tag/3.7.2) has been released which fixes a single bug with `--run_under` invcation.
> 
> Do we want to merge this PR and do 3.7.2 later or should we aim for 3.7.2 to avoid rebuilds of dependent packages?

I say update once, no need to rebuild packages twice.
