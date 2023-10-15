From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix treesitter updates
Date: Sun, 15 Oct 2023 16:47:54 +0000
Message-ID: <260927.c1763444926@nixpkgs.nixlore.dev>
In-Reply-To: <260927@nixpkgs.nixlore.dev>
References: <260927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260927#issuecomment-1763444926
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix @teto. It now works.

A few observations:
- The new version of the script seems more obscure and slower than the old version. When I look at the output, I fear that it is doing things twice. For instance `1345 plugins were checked` appears twice.
- Secondly, the plugins update commit as expected, but the nvim-treesitter grammars update the file without committing like it was the case before.
