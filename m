From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Fri, 03 Jun 2022 00:04:03 +0000
Message-ID: <174306.c1145458159@nixpkgs.nixlore.dev>
In-Reply-To: <174306@nixpkgs.nixlore.dev>
References: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306#issuecomment-1145458159
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to point out that this doesn't seem to help qmake find the proper location of spec files, so I wonder if something is still missing. See: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1145456741
