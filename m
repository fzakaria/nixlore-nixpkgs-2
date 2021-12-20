From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.fonttools: avoid deprecation warnings from fontTools.misc.py23
Date: Mon, 20 Dec 2021 15:16:28 +0000
Message-ID: <151415.c998015510@nixpkgs.nixlore.dev>
In-Reply-To: <151415@nixpkgs.nixlore.dev>
References: <151415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151415#issuecomment-998015510
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative would be to just delete the deprecation warning at https://github.com/fonttools/fonttools/blob/main/Lib/fontTools/misc/py23.py#L13, which seems OK since `fonttools` (< 2.7.0) itself is using the deprecated method. We'd need to reinstate the warning when fonttools gets updated to 2.7.0, though.
