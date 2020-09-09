From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: disable output splitting
Date: Wed, 09 Sep 2020 15:02:58 +0000
Message-ID: <97534.c689622071@nixpkgs.nixlore.dev>
In-Reply-To: <97534@nixpkgs.nixlore.dev>
References: <97534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97534#issuecomment-689622071
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake should respect `CMAKE_INSTALL_INCLUDEDIR`, not sure why this does not happen here and will not be able to debug until tomorrow. Please revert my changes in the meantime.
