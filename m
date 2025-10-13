From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: have per-user groups instead of common 'users' group
Date: Mon, 13 Oct 2025 18:46:13 +0000
Message-ID: <198296.c3398668154@nixpkgs.nixlore.dev>
In-Reply-To: <198296@nixpkgs.nixlore.dev>
References: <198296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198296#issuecomment-3398668154
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that turning on userborn with 

`services.userborn.enable = true; 
`

would provide this feature; there is a bug - https://github.com/NixOS/nixpkgs/issues/408507 - and it's experimental but it's documented here https://nixos.org/manual/nixos/stable/#sec-userborn
