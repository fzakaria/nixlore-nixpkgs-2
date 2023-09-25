From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildNixShellImage static PATH is too restrictive
Date: Mon, 25 Sep 2023 01:06:51 +0000
Message-ID: <211454.c1732750957@nixpkgs.nixlore.dev>
In-Reply-To: <211454@nixpkgs.nixlore.dev>
References: <211454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211454#issuecomment-1732750957
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also struggling with this issue and made a patch that adds `extraPackages` and runs it through lib.makeBinPath. Should I remove the makeBinPath and leave it as exercise for the user or just require everything to have a /bin/ subdir?
