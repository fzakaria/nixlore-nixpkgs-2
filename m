From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fastapi: mark broken for python 3.11
Date: Tue, 07 Feb 2023 03:02:34 +0000
Message-ID: <214766.c1420127520@nixpkgs.nixlore.dev>
In-Reply-To: <214766@nixpkgs.nixlore.dev>
References: <214766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214766#issuecomment-1420127520
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traced the issue back to a cython bug: https://github.com/NixOS/nixpkgs/pull/215046
