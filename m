From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: direnv doesn't install completely (shell is not hooked)
Date: Wed, 03 May 2023 12:41:13 +0000
Message-ID: <229645.c1532963480@nixpkgs.nixlore.dev>
In-Reply-To: <229645@nixpkgs.nixlore.dev>
References: <229645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229645#issuecomment-1532963480
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably intentional - we don't hook direnv into your she'll via nix-shell - that's a job for the module system. Maybe this should be further clarified on the website.
