From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Mon, 07 Jun 2021 19:12:39 +0000
Message-ID: <125505.c856189919@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#issuecomment-856189919
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion If you don't pass `-DCMAKE_BUILD_TYPE=Release` to cmake, `keepassxc` will be built in debug mode (by default).

... which is why I created this PR :smile:
