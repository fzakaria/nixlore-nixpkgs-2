From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: add at-spi2-core to qtbase
Date: Mon, 20 Sep 2021 19:14:40 +0000
Message-ID: <126710.c923206175@nixpkgs.nixlore.dev>
In-Reply-To: <126710@nixpkgs.nixlore.dev>
References: <126710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126710#issuecomment-923206175
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar fedora has this in buildRequires https://src.fedoraproject.org/rpms/qt5-qtbase/blob/rawhide/f/qt5-qtbase.spec#_163
and -core provides that https://src.fedoraproject.org/rpms/at-spi2-core/blob/rawhide/f/at-spi2-core.spec#_85

our configureFlags already have -accessibility so there is no need to add that
