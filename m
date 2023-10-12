From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python310Packages.opencv3: remove
Date: Thu, 12 Oct 2023 23:04:24 +0000
Message-ID: <260727.c1760489688@nixpkgs.nixlore.dev>
In-Reply-To: <260727@nixpkgs.nixlore.dev>
References: <260727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260727#issuecomment-1760489688
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For unknown reasons `nixpkgs-review` is adding `/nix/store/yyj8j05h1m5m8hg6pkc8xxvdad05imcw-python3.10-pdfminer-six-20221105` to `propagatedBuildInputs`, which breaks the build somehow due to being the wrong python version.
