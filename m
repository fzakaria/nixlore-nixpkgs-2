From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6Packages.callPackage should not add qt6.qtdeclarative to dependencies
Date: Fri, 27 May 2022 01:12:51 +0000
Message-ID: <174828.c1139189740@nixpkgs.nixlore.dev>
In-Reply-To: <174828@nixpkgs.nixlore.dev>
References: <174828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174828#issuecomment-1139189740
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually we are *abusing* qtwayland as a shortcut to bringing in qtdeclarative, this should be fixed too.
