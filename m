From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6Packages.callPackage should not add qt6.qtdeclarative to dependencies
Date: Fri, 27 May 2022 01:11:28 +0000
Message-ID: <174828.c1139189184@nixpkgs.nixlore.dev>
In-Reply-To: <174828@nixpkgs.nixlore.dev>
References: <174828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174828#issuecomment-1139189184
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favour of this change, but the proportion of qt cli app night be relatively small, and it's not immediately clear that qtwayland should be added if the build log yields Qt6::Widgets is missing.
