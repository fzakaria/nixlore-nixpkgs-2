From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Mon, 01 Feb 2021 15:53:39 +0000
Message-ID: <111330.c770957696@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-770957696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2021-02-01 15:59:04.016 Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

I think (some) Qt stuff was throwing this unless you installed it (via `nix-env` or `systemPackages`).
