From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Tue, 21 Jul 2020 12:00:26 +0000
Message-ID: <92997.c661813018@nixpkgs.nixlore.dev>
In-Reply-To: <92997@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#issuecomment-661813018
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rs-color, rs-depth and rs-distance cannot find some symbols from stdcpp library, e.g. :
librealsense2.so.2.36: undefined symbol: _ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev

Do you know how this package is named in nix ?
