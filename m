From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Sun, 07 Feb 2021 17:46:00 +0000
Message-ID: <112173.c774717277@nixpkgs.nixlore.dev>
In-Reply-To: <112173@nixpkgs.nixlore.dev>
References: <112173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112173#issuecomment-774717277
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed down the regression to a0d34c753b85e8207510f0e4d9001906250973e4. It looks like the new `buildInputs` are the cause of the failure. Before that `File-ShareDir` wasn't a dependency. @stigtsp, @samueldr.
