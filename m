From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kdeApplications: 20.04.3 -> 20.08.0
Date: Mon, 24 Aug 2020 10:19:09 +0000
Message-ID: <95893.c679041683@nixpkgs.nixlore.dev>
In-Reply-To: <95893@nixpkgs.nixlore.dev>
References: <95893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95893#issuecomment-679041683
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsForQt5.libqtav` is known to be broken, it doesn't have a stable release upstream with the newer Qt version.

It could be that the newer `khotkeys` and `kpmcore` are not compatible with Qt 5.12; should we mark `libsForQt512.khotkeys` and `libsForQt512.kpmcore` broken?
