From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 21:20:11 +0000
Message-ID: <177632.c1155723263@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1155723263
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be clear, if setting [allowImplicitNetworkAccess](https://github.com/golang/tools/blob/master/gopls/doc/settings.md#allowimplicitnetworkaccess-bool) works, then it definitely is not a nix issue as that would mean gopls is injecting the variable.
