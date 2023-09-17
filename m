From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tensorflow: 2.11.1 -> 2.13.0
Date: Sun, 17 Sep 2023 17:26:59 +0000
Message-ID: <254362.c1722525039@nixpkgs.nixlore.dev>
In-Reply-To: <254362@nixpkgs.nixlore.dev>
References: <254362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254362#issuecomment-1722525039
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, if disabling system packages is an option, this is how I got TF 2.13.0 to compile: https://github.com/NixOS/nixpkgs/commit/bcc36f91c93f6be1ab01224f2fbcaf7a82763896

Maybe it helps with existing build issues.

Didn't create a PR so far since I'm working on re-enabling system packages for the build.
