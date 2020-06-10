From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python does not build on macOS with current staging
Date: Wed, 10 Jun 2020 11:32:41 +0000
Message-ID: <89912.c641942281@nixpkgs.nixlore.dev>
In-Reply-To: <89912@nixpkgs.nixlore.dev>
References: <89912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89912#issuecomment-641942281
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I do `python3Minimal = (python37.override {` instead of `python3Minimal = (python38.override {`, it still doesn't work.

Only the revert does the trick for me.
