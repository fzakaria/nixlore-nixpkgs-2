From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Wed, 23 Sep 2020 08:39:59 +0000
Message-ID: <98506.c697221761@nixpkgs.nixlore.dev>
In-Reply-To: <98506@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#issuecomment-697221761
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worry a bit about adding yet another dimension to the "how have you set up your neovim configuration in nix(os)". Could you expand a bit on the motivation? I'm not entirely sure I understand it completely. Is this mainly about the ability of adding files to `ftplugin`? Couldn't we somehow achieve that with the wrapper as well, for example by adding a custom prefix somehow?

Besides that, having it documented in `man configuration.nix` is and advantage of course.
