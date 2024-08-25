From: "janvogt" <janvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: set NIX_LD as session variable
Date: Sun, 25 Aug 2024 19:27:58 +0000
Message-ID: <236465.c2308965715@nixpkgs.nixlore.dev>
In-Reply-To: <236465@nixpkgs.nixlore.dev>
References: <236465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236465#issuecomment-2308965715
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Under which conditions is this needed?

From my perspective this isn't needed anymore: I encountered the problem when using VSCode SSH Server and was able to fix it with that patch. However, now I am using nix-ld-rs and do not use that patch anymore. I didn't further investigate / don't remember why. Looking at the provided ssh test invokation, the problem, as I recall, seems to be fixed.
