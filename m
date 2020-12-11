From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Fri, 11 Dec 2020 19:08:46 +0000
Message-ID: <102168.c743371733@nixpkgs.nixlore.dev>
In-Reply-To: <102168@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#issuecomment-743371733
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For clarity I've kept `libsForQt5` for now. Once everything else is fine, we can do a simple replacement to the chosen name.

If what's here now is fine, I'll move over more `callPackage` lines into `qt-packages.nix`.
