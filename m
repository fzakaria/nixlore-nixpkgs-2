From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add exe attribute to packages
Date: Mon, 07 Feb 2022 14:39:43 +0000
Message-ID: <158461.c1031539485@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461#issuecomment-1031539485
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems better to me to have a *function* that returns the main program for a package, rather than pollute the attribute namespace of every package with a magic attribute. I.e. I'd prefer `getMainProgram pkgs.hello` to `pkgs.hello.exe`.
