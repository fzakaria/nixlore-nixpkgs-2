From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Mon, 07 Jun 2021 15:51:52 +0000
Message-ID: <125505.c856057332@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#issuecomment-856057332
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion When `keepassxc` is compiled in debug mode it will enable gcc's `-Werror` flag, which causes the build to fail when it encounters a compiler warning.

Specifically, and as I mentioned above, the build failed for me due to the warnings in keepassxreboot/keepassxc#1932.
