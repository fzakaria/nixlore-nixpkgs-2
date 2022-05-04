From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exaile: add python3 to PATH
Date: Wed, 04 May 2022 20:58:11 +0000
Message-ID: <169494.c1117932386@nixpkgs.nixlore.dev>
In-Reply-To: <169494@nixpkgs.nixlore.dev>
References: <169494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169494#issuecomment-1117932386
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't reproduce that error. I wonder if there are some under-specified system requirements for the icon theme to work.

The number of wrappers I don't find surprising. One is the executable produced by exaile's Makefile, one is the wrapper in the postInstall hook to set the PATH and PYTHONPATH, and another is added by the wrapGAppsHook.
