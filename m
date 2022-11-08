From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt.sh: get sha256 from server
Date: Tue, 08 Nov 2022 20:27:14 +0000
Message-ID: <148121.c1307787317@nixpkgs.nixlore.dev>
In-Reply-To: <148121@nixpkgs.nixlore.dev>
References: <148121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148121#issuecomment-1307787317
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/maui` because maui doesn't have a single directory that contains all tarballs. It also relies on using e.g. `-A *-2.2.0.tar.xz`.
