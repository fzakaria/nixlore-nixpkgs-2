From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Tue, 10 Jan 2023 13:48:44 +0000
Message-ID: <207758.c1377312143@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1377312143
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@duament the idea is good

the include statment /var/lib/nftables/* effectivly turns /var/lib/nftables into /etc/nftables.d - do we want that? and perhaps it could be /etc/nftables.d directly then

and deletions added by the user (without .tables) still aren't handled. they won't be run on execStop. should we account for that? or is using .tables the only valid solution then?
