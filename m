From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Tue, 15 Nov 2022 12:21:02 +0000
Message-ID: <199599.c1315235954@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1315235954
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sed-replacing a string after checking it is indeed present and unique might be safe until linkers start implementing something very unexpected.

I don't think we need to support arbitrary linkers here and the ones I know don't do this -> Even than a simple check after patching should quickly reveal this.
