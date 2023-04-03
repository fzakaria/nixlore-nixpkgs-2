From: "FGiuliari" <FGiuliari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.9.0 -> 0.9.1
Date: Mon, 03 Apr 2023 13:44:31 +0000
Message-ID: <223738.c1494350857@nixpkgs.nixlore.dev>
In-Reply-To: <223738@nixpkgs.nixlore.dev>
References: <223738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223738#issuecomment-1494350857
X-GitHub-Login: FGiuliari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
when using logseq 0.9.1 the block search doesn't work. (never display any search results)

in console it output this every time you create a new block (paragraph)

Error: The module '/nix/store/pzkz8dw90waywpff46z4fb3lj3ck6zya-logseq-0.9.1/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 107. This version of Node.js requires
NODE_MODULE_VERSION 113. Please try re-compiling or re-installing

I'm not on NixOs, and am using channel unstable.
