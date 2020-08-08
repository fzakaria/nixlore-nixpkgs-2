From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Sat, 08 Aug 2020 00:32:23 +0000
Message-ID: <93761.c670795878@nixpkgs.nixlore.dev>
In-Reply-To: <93761@nixpkgs.nixlore.dev>
References: <93761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93761#issuecomment-670795878
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am investigating this. `-Xarch_x86_64` is not added without us [calling](https://github.com/NixOS/nixpkgs/blob/3735c9ef908eceaf348215c7669870945eb3262a/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L54) cmake with `-DCMAKE_OSX_ARCHITECTURES=x86_64` (on Linux!), but Audacity used to be building even with this option…
