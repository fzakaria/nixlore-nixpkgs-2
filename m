From: "ldtjcdrs" <ldtjcdrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Thu, 21 Dec 2023 19:37:49 +0000
Message-ID: <163024.c1866832926@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-1866832926
X-GitHub-Login: ldtjcdrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the `.kopiaginore` file cannot be a symlink, so there's an issue with managing it declaratively as part of a `home-manager` config, for example. https://github.com/kopia/kopia/issues/2037
