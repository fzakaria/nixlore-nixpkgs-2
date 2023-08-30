From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libicns: 0.8.1 -> unstable-2022-04-10
Date: Wed, 30 Aug 2023 04:10:36 +0000
Message-ID: <252255.c1698458702@nixpkgs.nixlore.dev>
In-Reply-To: <252255@nixpkgs.nixlore.dev>
References: <252255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252255#issuecomment-1698458702
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the failures:

* kotatogram-desktop and mikutter fail due to dependencies (tg_owt and ruby-glib respectively). tg_owt is missing a file (causing `cmake` to fail), and ruby-glib fails due to a compiler error (`static declaration of 'g_bookmark_file_get_type' follows non-static declaration`); and
* urbanterror is not supported on aarch64-linux.
