From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: fix darwin build
Date: Fri, 10 Feb 2023 10:37:13 +0000
Message-ID: <215041.c1425601514@nixpkgs.nixlore.dev>
In-Reply-To: <215041@nixpkgs.nixlore.dev>
References: <215041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215041#issuecomment-1425601514
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The niche empty string caused by `optionalString`... Didn't foresee that.
