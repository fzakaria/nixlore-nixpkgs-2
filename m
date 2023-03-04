From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: Add basic tree-sitter support
Date: Sat, 04 Mar 2023 23:18:27 +0000
Message-ID: <219559.c1454918931@nixpkgs.nixlore.dev>
In-Reply-To: <219559@nixpkgs.nixlore.dev>
References: <219559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219559#issuecomment-1454918931
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you also need to add `TREE_SITTER_LIBS`. See:
https://github.com/nix-community/emacs-overlay/blob/2efd7c8d60ce0750097bbd327ec083e3ce545b31/overlays/emacs.nix#L78-L104
