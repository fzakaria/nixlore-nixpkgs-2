From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: Fix darwin build
Date: Mon, 08 May 2023 14:02:22 +0000
Message-ID: <230681.c1538412929@nixpkgs.nixlore.dev>
In-Reply-To: <230681@nixpkgs.nixlore.dev>
References: <230681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230681#issuecomment-1538412929
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got broken in https://github.com/NixOS/nixpkgs/pull/229848 @K900 

because the new optionalString wasn't in the stdenv.isLinux conditional, a new parenthesis around the string would have avoided the issue
