From: "albakham" <albakham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-music: 0.11.0 -> 0.11.7
Date: Mon, 03 Aug 2020 13:03:17 +0000
Message-ID: <93970.c668010473@nixpkgs.nixlore.dev>
In-Reply-To: <93970@nixpkgs.nixlore.dev>
References: <93970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93970#issuecomment-668010473
X-GitHub-Login: albakham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Changes](https://gitlab.com/sublime-music/sublime-music/-/blob/v0.11.7/CHANGELOG.rst) look okay though we might want to switch to 0.11.7, which has been released in the meanwhile. https://gitlab.com/sublime-music/sublime-music/-/issues/179 might be problematic.

I don't think it's required to put the files in `lib` specifically in `share` since nixos doesn't work like that at the system level, so a patch may not be necessary?

Anyway, I updated to 0.11.7
