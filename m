From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sanoid Template variable not functioning
Date: Sat, 16 Jul 2022 01:29:54 +0000
Message-ID: <181561.c1186049884@nixpkgs.nixlore.dev>
In-Reply-To: <181561@nixpkgs.nixlore.dev>
References: <181561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181561#issuecomment-1186049884
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is either a bug `mkAliasDefinitions` or in the way it is used. Sanoid is the only user of this function in the entirety of nixpkgs, so I can't check other examples.

cc @ju1m
