From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: disable output splitting
Date: Thu, 10 Sep 2020 20:12:49 +0000
Message-ID: <97534.c690694780@nixpkgs.nixlore.dev>
In-Reply-To: <97534@nixpkgs.nixlore.dev>
References: <97534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97534#issuecomment-690694780
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, this should actually be `${CMAKE_INSTALL_INCLUDEDIR}` https://github.com/Exiv2/exiv2/blob/bb771e5ea9fb1470a47227a040dc6b14274bb77a/src/CMakeLists.txt#L162
