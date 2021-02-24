From: "rdw20170120" <rdw20170120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Wed, 24 Feb 2021 19:45:54 +0000
Message-ID: <106844.c785327813@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-785327813
X-GitHub-Login: rdw20170120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for filling in that crucial bit.  The issue is the intentional dynamic nature of (GUI) applications, which were designed and built for traditional Linux systems.  Meld is my first foray into using Nix to manage GUI applications, which I now understand is still a wild beast.  Most likely, fixing that will never be truly possible without a complete (and perhaps undesirable) redesign.  I am switching my tooling from Vim to Emacs (Spacemacs), so it is time for me to also embrace using that for working with diffs.  I was being lazy with Meld.
