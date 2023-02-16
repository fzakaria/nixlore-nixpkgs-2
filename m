From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mongoc: 1.23.1 -> 1.23.2
Date: Thu, 16 Feb 2023 01:02:33 +0000
Message-ID: <216226.c1432311317@nixpkgs.nixlore.dev>
In-Reply-To: <216226@nixpkgs.nixlore.dev>
References: <216226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216226#issuecomment-1432311317
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may add `broken = stdenv.isDarwin && stdenv.isx86_64;` to meta.
