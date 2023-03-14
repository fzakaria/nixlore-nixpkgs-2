From: "martiert" <martiert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: Support defining the zone file using nix expressions
Date: Tue, 14 Mar 2023 07:26:35 +0000
Message-ID: <221120.c1467529063@nixpkgs.nixlore.dev>
In-Reply-To: <221120@nixpkgs.nixlore.dev>
References: <221120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221120#issuecomment-1467529063
X-GitHub-Login: martiert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a pretty nice library. It would at least make sense to move the creation of the zone file into its own lib, so it can be reused by non-bind daemons.

Or does it make more sense to not put this functionality into nixpkgs itself, and rather have people use that library?
