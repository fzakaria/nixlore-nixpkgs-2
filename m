From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6Packages.callPackage should not add qt6.qtdeclarative to dependencies
Date: Fri, 27 May 2022 01:17:00 +0000
Message-ID: <174828.c1139191430@nixpkgs.nixlore.dev>
In-Reply-To: <174828@nixpkgs.nixlore.dev>
References: <174828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174828#issuecomment-1139191430
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's not immediately clear that qtwayland should be added if the build log yields Qt6::Widgets is missing.

we could patch the cmake message to "please add qtdeclarative to your propagatedBuildInputs"

the alternative would be to add a `qtDisableGui` flag, but thats more obscure than buildInputs
