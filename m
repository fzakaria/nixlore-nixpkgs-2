From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: explicitly set 'configurePlatforms = [ ];'
Date: Thu, 23 Jun 2022 09:41:06 +0000
Message-ID: <178689.c1164185734@nixpkgs.nixlore.dev>
In-Reply-To: <178689@nixpkgs.nixlore.dev>
References: <178689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178689#issuecomment-1164185734
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont know about this option I suspect it's about cross-platform compilation (EDIT: I see the issue you linked). 
Would it be interesting to modify upstream to accept the flag instead (doesn't seem like it would) ? having to add `configurePlatforms = [ ];` to this many packages kinda feels off.
