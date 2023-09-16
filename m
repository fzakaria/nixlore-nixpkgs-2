From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyrender: init at 0.1.45
Date: Sat, 16 Sep 2023 17:52:46 +0000
Message-ID: <202434.c1722281829@nixpkgs.nixlore.dev>
In-Reply-To: <202434@nixpkgs.nixlore.dev>
References: <202434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202434#issuecomment-1722281829
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This force push:
* rebase on master
* revert pythonRelaxDepsHook

Is it just me, or is pythonRelaxDepsHook flaky?

@ofborg build python310Packages.pyrender python311Packages.pyrender
@ofborg build python310Packages.pyopengl python311Packages.pyopengl
