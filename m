From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.5.8 -> 10.5.10
Date: Sun, 09 May 2021 13:21:47 +0000
Message-ID: <122132.c835807217@nixpkgs.nixlore.dev>
In-Reply-To: <122132@nixpkgs.nixlore.dev>
References: <122132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122132#issuecomment-835807217
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the let is definitely fine, but what's the upside to linking the library instead of just linking the folder?
Except for not creating a symlink loop, I guess.
