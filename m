From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5, libsForQt5: 5.14 -> 5.15 on darwin
Date: Mon, 01 Aug 2022 13:34:53 +0000
Message-ID: <184560.c1201214665@nixpkgs.nixlore.dev>
In-Reply-To: <184560@nixpkgs.nixlore.dev>
References: <184560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184560#issuecomment-1201214665
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Qt 5.14 was always ready but not fully ready for x86_64-darwin. The `qt514.qtwebengine` requires some Metal extensions that are hard to patch out for 10.12 SDK.
