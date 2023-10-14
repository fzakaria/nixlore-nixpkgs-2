From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix treesitter updates
Date: Sat, 14 Oct 2023 19:47:09 +0000
Message-ID: <260927.c1763160847@nixpkgs.nixlore.dev>
In-Reply-To: <260927@nixpkgs.nixlore.dev>
References: <260927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260927#issuecomment-1763160847
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you might need to use `nix build` with either `--json` or `--print-out-paths`, in addition you can probably use `-f` to save some boilerplate
