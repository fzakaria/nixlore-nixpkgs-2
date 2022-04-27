From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run disabled by default on NixOS 22.05
Date: Wed, 27 Apr 2022 06:01:57 +0000
Message-ID: <170465.c1110577037@nixpkgs.nixlore.dev>
In-Reply-To: <170465@nixpkgs.nixlore.dev>
References: <170465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170465#issuecomment-1110577037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see why Nixpkgs/NixOS should override these defaults of Nix.  If they should change (which I'm not sure of), it should be done in Nix itself.

Defaulting to 2.3 doesn't seem good (anymore), as you'd probably be complicating life of many other users (for flakes mainly, I think).

From my point of view, enabling the features is pretty simple, and there are various ways (e.g. interactive-only alias).  It's a form of acknowledgment that the enabled UI is unstable.  In this sense I see disablement of `nix run` more of a bugfix than regression.
