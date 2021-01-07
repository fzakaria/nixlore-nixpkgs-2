From: "fanzeyi" <fanzeyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: add darwin support
Date: Thu, 07 Jan 2021 04:51:39 +0000
Message-ID: <108632.c755882504@nixpkgs.nixlore.dev>
In-Reply-To: <108632@nixpkgs.nixlore.dev>
References: <108632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108632#issuecomment-755882504
X-GitHub-Login: fanzeyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be ready to be reviewed. It will produce `WezTerm.app` at `~/.nix-profile/Applications` which aligns with what the package iTerm2.app does.

I don't think I can test sandbox mode on macOS since after I turning it on nix panics with a loader error.
