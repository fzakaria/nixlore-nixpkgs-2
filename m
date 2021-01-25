From: "austinharris" <austinharris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Mon, 25 Jan 2021 04:51:50 +0000
Message-ID: <106988.c766538393@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-766538393
X-GitHub-Login: austinharris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change doesn't build for me on a darwin system using clang due to the autoPatchElf script not having $READELF defined. I'm not sure the proper fix, but I am trying to build with exporting READELF in preConfigure. @drewrisinger
