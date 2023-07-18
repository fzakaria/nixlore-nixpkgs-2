From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Tue, 18 Jul 2023 07:40:43 +0000
Message-ID: <240329.c1639676563@nixpkgs.nixlore.dev>
In-Reply-To: <240329@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#issuecomment-1639676563
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can do `git status` and then take the hash of the oldest one you want to remove and write `git reset $hash --mixed, there is multiple modes, you probably want to use mixed here.
