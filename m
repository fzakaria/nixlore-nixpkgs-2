From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Sun, 23 Apr 2023 19:54:44 +0000
Message-ID: <223593.c1519142998@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1519142998
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding the like I tried building my configuration with `nixos-rebuild -I nixpkgs=<path-to-nixpgs-with-pr> switch` and got the error:

    error: Could not resolve plugin 17718

I also tried `17718-github-copilot` just to make sure, similar error.
