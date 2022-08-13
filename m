From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building polars fails with cmake dependency error
Date: Sat, 13 Aug 2022 02:46:27 +0000
Message-ID: <186245.c1213637837@nixpkgs.nixlore.dev>
In-Reply-To: <186245@nixpkgs.nixlore.dev>
References: <186245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186245#issuecomment-1213637837
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes unfortunately polar is broken, it needs to be updated. I unfortunately can't maintain it anymore.
The error you get is because of a dependency that fails to build.
On unstable polars has been marked as broken to prevent people from getting this.
