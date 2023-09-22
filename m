From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow using as shebang on darwin (`#!/... --script`)
Date: Fri, 22 Sep 2023 20:15:31 +0000
Message-ID: <253227.c1731986318@nixpkgs.nixlore.dev>
In-Reply-To: <253227@nixpkgs.nixlore.dev>
References: <253227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253227#issuecomment-1731986318
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failing on Darwin.

You're right, that's surprising because the actual script works locally on my darwin machine. It must be the tests, specifically.

Do you know what command to use to run those tests locally? I tried `nix-build -A emacs.tests` from nixpkgs root but that (apparently) only runs on Linux
