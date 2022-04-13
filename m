From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Wed, 13 Apr 2022 12:43:11 +0000
Message-ID: <158005.c1098005491@nixpkgs.nixlore.dev>
In-Reply-To: <158005@nixpkgs.nixlore.dev>
References: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005#issuecomment-1098005491
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin What version of `nyxt` did you build? I'd expect that it is working because the sandbox is disabled on nyxt's side since https://github.com/atlas-engineer/nyxt/commit/48ac0d8727f1ca1428188a1ab2c05b7be5f6cc51, but this commit is not part of any release and thus not in nixpkgs.

A workaround in nixpkgs could be applying the commit as a patch on top of the release we're shipping until upstream comes up with a proper solution.
