From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] htmldoc: fix darwin build
Date: Thu, 23 Jun 2022 12:53:54 +0000
Message-ID: <178725.c1164372588@nixpkgs.nixlore.dev>
In-Reply-To: <178725@nixpkgs.nixlore.dev>
References: <178725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178725#issuecomment-1164372588
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might affect a large number of packages and we'd better open an tracking issue, either support creating universal binaries or filtering out these flags in cc wrapper.
