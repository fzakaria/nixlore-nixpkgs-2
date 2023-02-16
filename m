From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.formulaic: init at 0.5.2
Date: Thu, 16 Feb 2023 22:08:17 +0000
Message-ID: <215155.c1433782101@nixpkgs.nixlore.dev>
In-Reply-To: <215155@nixpkgs.nixlore.dev>
References: <215155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215155#issuecomment-1433782101
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For unclear reasons `interface_meta.__version__` is still incorrectly set to 0.0.0, but depending packages correctly detect the true version.  [Somewhat surprisingly, this was also true of the previous version of this PR where dynamic versioning was set to `false` in `pyproject.toml`.]
