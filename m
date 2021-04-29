From: "alexeicolin" <alexeicolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Thu, 29 Apr 2021 00:54:52 +0000
Message-ID: <93327.c828875088@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-828875088
X-GitHub-Login: alexeicolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't care if it takes 30Gb of storage, 13 hours of compiling from source, I just want the code to be 100% immune to bit-rot.

Exactly my use case, too. Gentoo Prefix has been fulfilling this use case well for me successfully. Especially, coupled with git-lfs where I store the source tarballs. A complete self-contained system with versions of everything clear and frozen and everything built from source, just add a kernel (even macOS Darwin is supported). Portage supports whatever set of versions you want to leave exposed as options without any VCS archeology. Excuse the marketing.
