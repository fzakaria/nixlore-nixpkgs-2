From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Sun, 11 Jun 2023 23:27:31 +0000
Message-ID: <193880.c1586376846@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-1586376846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However if you with to have a NixOS module that would allow you to configure Nushell's defaults declaratively you should phrase it a little different. Something like "Module request: Nushell configuration". That would also be a `9.needs: package (new)` label, not a package request, as Nushell is already in nixpkgs.
