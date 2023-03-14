From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: Support defining the zone file using nix expressions
Date: Tue, 14 Mar 2023 07:28:58 +0000
Message-ID: <221120.c1467533345@nixpkgs.nixlore.dev>
In-Reply-To: <221120@nixpkgs.nixlore.dev>
References: <221120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221120#issuecomment-1467533345
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best path forward would be integrating it into nixpkgs, IMO. Anyway, there are a lot of DNS servers packaged in nixpkgs, having a generic interface not tied to bind benefits them all.
