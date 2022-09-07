From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zrythm: crashes on startup
Date: Wed, 07 Sep 2022 21:26:13 +0000
Message-ID: <184839.c1239907456@nixpkgs.nixlore.dev>
In-Reply-To: <184839@nixpkgs.nixlore.dev>
References: <184839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184839#issuecomment-1239907456
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `libsForQt5.breeze-icons` to `systemPackages` fixes this btw. But maybe the zrythm package should depend on `breeze-icons` directly to avoid this?
