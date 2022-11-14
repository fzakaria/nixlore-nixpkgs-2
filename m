From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter is incompatible with some of the treesitter grammars
Date: Mon, 14 Nov 2022 10:04:52 +0000
Message-ID: <147420.c1313411251@nixpkgs.nixlore.dev>
In-Reply-To: <147420@nixpkgs.nixlore.dev>
References: <147420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147420#issuecomment-1313411251
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #198606; you will have to switch over to the `nvim-treesitter.withPlugins` to use the nvim lockfile versions.
