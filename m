From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: add liburing
Date: Tue, 09 Nov 2021 11:12:53 +0000
Message-ID: <145117.c964050319@nixpkgs.nixlore.dev>
In-Reply-To: <145117@nixpkgs.nixlore.dev>
References: <145117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145117#issuecomment-964050319
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After we merge #145127, we could still go ahead with this, because mariadb then detects this and doesn't use io_uring if a potentially buggy kernel version is in use.
