From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Thu, 10 Jun 2021 19:33:18 +0000
Message-ID: <126458.c858963978@nixpkgs.nixlore.dev>
In-Reply-To: <126458@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#issuecomment-858963978
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should instead change the condition
> https://github.com/NixOS/nixpkgs/blob/576c0f0cf2b44b5f83ec3c2031a37d86da7d3233/pkgs/tools/typesetting/tex/texlive/default.nix#L132
> 
> 
> to `fixedHash != null`?

That makes sense, and I have added a new commit following this strategy. It works as intended on my machine. Not sure what `ofborg-internal-error` means, though.
