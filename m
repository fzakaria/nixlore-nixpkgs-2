From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.combine: link TEXMFDIST in $out/share for backward compatibility
Date: Wed, 24 May 2023 22:43:46 +0000
Message-ID: <233882.r1442842903@nixpkgs.nixlore.dev>
In-Reply-To: <233882@nixpkgs.nixlore.dev>
References: <233882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233882#pullrequestreview-1442842903
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apart from compatibility, I like that this makes it more obvious how one can manually inspect the texlive tree. This is for example useful when one wants to grep TEXMFDIST to find out which package defines a certain control sequence. (yes, you also can `cd $( kpsewhich -expand-path='$TEXMFDIST')`,  but this feels “less natural” to me).

For this reason it might even be worthwhile to keep this (or a symlinked TEXMFROOT) around indefinitely.

Reviewed-by: apfelkuchen6 <apfelkuchen6@users.noreply.github.com>
