From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: disable stack protector on aarch64-darwin
Date: Thu, 10 Feb 2022 17:34:51 +0000
Message-ID: <158992.c1035213311@nixpkgs.nixlore.dev>
In-Reply-To: <158992@nixpkgs.nixlore.dev>
References: <158992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158992#issuecomment-1035213311
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix for this is https://github.com/NixOS/nixpkgs/pull/151983, since it is a `gfortran` problem. The present PR should be an acceptable stopgap, though, since the workaround is already used in a few places in nixpkgs.
