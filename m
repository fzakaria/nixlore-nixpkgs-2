From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sun, 27 Feb 2022 16:26:46 +0000
Message-ID: <127902.c1053606659@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1053606659
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's at least two pull requests converging on this: #155360 by @Atemu and #138424 by @mikroskeem.

I'm not versed enough with nix nor building from source to know which one of these are further along. From what I've gathered @Atemu's PR is trying to roll the `emacsMacport` derivation into the standard Emacs derivation (and therefore adding `aarch64` support) and @mikroskeem is just trying to get the `emacsMacport` derivation working on `aarch64`.

I apologize in advance if my ignorance here misrepresents the efforts here. Thanks for all the help!
