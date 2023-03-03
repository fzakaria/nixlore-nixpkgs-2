From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Fri, 03 Mar 2023 19:41:53 +0000
Message-ID: <219235.c1454044255@nixpkgs.nixlore.dev>
In-Reply-To: <219235@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#issuecomment-1454044255
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all that's left to do is to move `import ./ascii-table.nix` to the top of the file and expose `escapeURL` in `lib/default.nix`.
