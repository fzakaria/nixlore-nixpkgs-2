From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.postcss-cli: fix execution of binary
Date: Fri, 01 Apr 2022 13:15:01 +0000
Message-ID: <166804.c1085887290@nixpkgs.nixlore.dev>
In-Reply-To: <166804@nixpkgs.nixlore.dev>
References: <166804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166804#issuecomment-1085887290
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, if I remove it, the parts of the test after the code where it currently fails, also fail.

But you don't currently link autoprefixer? You only link postcss, but the wrapProgram call adds both postcss and autoprefixer to NODE_PATH, so shouldn't we also link autoprefixer, in addition to postcss?
