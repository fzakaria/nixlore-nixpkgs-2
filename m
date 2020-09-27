From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: 1.20200601 -> 1.20200902
Date: Sun, 27 Sep 2020 02:03:45 +0000
Message-ID: <98429.c699572984@nixpkgs.nixlore.dev>
In-Reply-To: <98429@nixpkgs.nixlore.dev>
References: <98429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98429#issuecomment-699572984
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://nixos.org/manual/nixpkgs/unstable/#chap-packageconfig:
>The package isn't intended to run on the given system, as none of its meta.platforms match the given system.

This package is only intended to run on Raspberry Pis so this seems correct. Unless meta.platforms is about building instead of running. In any case not relevant to this pull request.
