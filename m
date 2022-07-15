From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Fri, 15 Jul 2022 23:54:28 +0000
Message-ID: <181180.c1186028720@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1186028720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edolstra I noticed that the fallback paths for `x86_64-linux` and `x86_64-darwin` is missing in `cache.nixos.org`, may you fix this?

This appears again on 2.10.3, turns out to be some bad negative caching on our CDN.
`https://cache.nixos.org/3af6g226v4hsv6x7xzh23d6wqyq0nzjp.narinfo`
`https://aseipp-nix-cache.global.ssl.fastly.net/3af6g226v4hsv6x7xzh23d6wqyq0nzjp.narinfo`
