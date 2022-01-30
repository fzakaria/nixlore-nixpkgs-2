From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2: pass verbose flag from stage-1
Date: Sun, 30 Jan 2022 21:09:20 +0000
Message-ID: <157403.c1025231699@nixpkgs.nixlore.dev>
In-Reply-To: <157403@nixpkgs.nixlore.dev>
References: <157403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157403#issuecomment-1025231699
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but that's kinda the problem with both (IMHO): the source of the verbosity is from `boot.initrd.verbose`, while `stage2` isn't really the initrd anymore (so it doesn't make sense for an initrd option to control something outside of the initrd).

Pretty much summed up by this comment: https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1024198268
