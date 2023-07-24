From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2: fix conf file loading warnings
Date: Mon, 24 Jul 2023 00:56:07 +0000
Message-ID: <244969.c1647040168@nixpkgs.nixlore.dev>
In-Reply-To: <244969@nixpkgs.nixlore.dev>
References: <244969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244969#issuecomment-1647040168
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we should passthru `libblockdev` from `udisks2` to avoid potential version mismatch in case a custom `udisks2` package is in use.
