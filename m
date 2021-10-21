From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install KDE global themes
Date: Thu, 21 Oct 2021 07:48:19 +0000
Message-ID: <106602.c948347975@nixpkgs.nixlore.dev>
In-Reply-To: <106602@nixpkgs.nixlore.dev>
References: <106602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106602#issuecomment-948347975
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that KDE tries to install to the nix store, which obviously fails. 

Same as https://github.com/NixOS/nixpkgs/issues/98997 and https://github.com/NixOS/nixpkgs/issues/99071
