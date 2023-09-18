From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: use finalAttrs in all packages I maintain
Date: Mon, 18 Sep 2023 14:28:49 +0000
Message-ID: <255902.c1723542320@nixpkgs.nixlore.dev>
In-Reply-To: <255902@nixpkgs.nixlore.dev>
References: <255902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255902#issuecomment-1723542320
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer something like "use finalAttrs in mkDerivation" over "give stdenv.mkDerivation a function". And for those commits which also touch the formatting, maybe "use finalAttrs in mkDerivation + reformat".
