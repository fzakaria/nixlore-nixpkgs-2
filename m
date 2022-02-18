From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl5.34.0-Net-SSLeay-1.88: perl is loading libcrypto in an unsafe way
Date: Fri, 18 Feb 2022 10:23:50 +0000
Message-ID: <160258.c1044284064@nixpkgs.nixlore.dev>
In-Reply-To: <160258@nixpkgs.nixlore.dev>
References: <160258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160258#issuecomment-1044284064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mstone 
Thank you, I tested worked too.
Also I see perlPackages.XMLLibXML need "pkgs.zlib" too, So I create a pr https://github.com/NixOS/nixpkgs/pull/160598 .
