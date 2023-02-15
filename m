From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocksdb: install_name_tool not found when cross compiling on darwin
Date: Wed, 15 Feb 2023 09:47:53 +0000
Message-ID: <216431.c1431033484@nixpkgs.nixlore.dev>
In-Reply-To: <216431@nixpkgs.nixlore.dev>
References: <216431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216431#issuecomment-1431033484
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems we should put `${stdenv.cc.bintools.targetPrefix}` in front of `install_name_tool`.
