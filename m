From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Wed, 24 Feb 2021 02:04:46 +0000
Message-ID: <113592.c784689001@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-784689001
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: The bug was fixed upstream! I've verified that `.` triggers a completion pop-up in `lsp-mode`. Unfortunately GitLab CI is having issues which are causing emacs-overlay update failures. If you want to test it ASAP you can use https://github.com/collares/emacs-overlay/tree/gccemacs-lsp-mode.
