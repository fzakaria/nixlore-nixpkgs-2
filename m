From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git hooks templates have store paths in their shebangs
Date: Fri, 22 Dec 2023 16:26:00 +0000
Message-ID: <199364.c1867868685@nixpkgs.nixlore.dev>
In-Reply-To: <199364@nixpkgs.nixlore.dev>
References: <199364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199364#issuecomment-1867868685
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that this is caused by this piece in the upstream source code.
https://github.com/git/git/blob/564d0252ca632e0264ed670534a51d18a689ef5d/templates/Makefile#L44-L46
