From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package-Requires not respected by emacsPackages breaks emacs packages at runtime
Date: Tue, 02 Aug 2022 21:50:38 +0000
Message-ID: <182645.c1203248483@nixpkgs.nixlore.dev>
In-Reply-To: <182645@nixpkgs.nixlore.dev>
References: <182645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182645#issuecomment-1203248483
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-doom-emacs doesn't take this into account, it just blindly collects the packages requested from straight.el to install and resolves them from emacs-overlay
