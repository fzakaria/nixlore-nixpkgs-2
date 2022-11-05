From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Add withPlugins
Date: Sat, 05 Nov 2022 18:29:04 +0000
Message-ID: <116547.c1304606794@nixpkgs.nixlore.dev>
In-Reply-To: <116547@nixpkgs.nixlore.dev>
References: <116547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116547#issuecomment-1304606794
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, where do we go from here. This thing exists now, but I’m not very happy about it, especially the part where it does some weird string operations on the grammar drv names.

There is a collection of nvim-specific tree-sitter grammars now as well: https://github.com/NixOS/nixpkgs/pull/198606
