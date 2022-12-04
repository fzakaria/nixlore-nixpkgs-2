From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sun, 04 Dec 2022 02:54:08 +0000
Message-ID: <204181.c1336307535@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336307535
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the environment variable `$LD_LIBRARY_PATH` set? It could cause applications to load wrong libraries.
