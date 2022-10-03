From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.buildVimPlugin: hard error if called without pname+version
Date: Mon, 03 Oct 2022 18:42:52 +0000
Message-ID: <194069.c1265878786@nixpkgs.nixlore.dev>
In-Reply-To: <194069@nixpkgs.nixlore.dev>
References: <194069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194069#issuecomment-1265878786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pname should always be used in combination with version. Only supplying pname is not something that is usually supported and mkDerivation would error inside of nix when done.
