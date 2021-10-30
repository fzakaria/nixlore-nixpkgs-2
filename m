From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "coreutils: 8.32 -> 9.0" for darwin only
Date: Sat, 30 Oct 2021 00:41:52 +0000
Message-ID: <142836.c955115038@nixpkgs.nixlore.dev>
In-Reply-To: <142836@nixpkgs.nixlore.dev>
References: <142836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142836#issuecomment-955115038
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada now that we have disabled SEEK_HOLE, would you be able to check if we can un-revert this on darwin? I would myself but I wasn't able to reproduce any of the darwin issues on my end.
