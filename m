From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-gitignore: Optimise performance"
Date: Mon, 04 Jan 2021 13:06:32 +0000
Message-ID: <107715.c753964163@nixpkgs.nixlore.dev>
In-Reply-To: <107715@nixpkgs.nixlore.dev>
References: <107715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107715#issuecomment-753964163
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't "just a performance optimisation", it made `nix-gitignore` actually usable on non-toy repos. 
Without these changes memory & CPU usage is simply so bad that nix-gitignore is unusable.
