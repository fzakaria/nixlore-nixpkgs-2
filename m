From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: disable universal build for libpcap on darwin
Date: Thu, 11 Feb 2021 01:05:47 +0000
Message-ID: <112181.c777144612@nixpkgs.nixlore.dev>
In-Reply-To: <112181@nixpkgs.nixlore.dev>
References: <112181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112181#issuecomment-777144612
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at upstream's [configure script](https://github.com/the-tcpdump-group/libpcap/blob/libpcap-1.9.1/configure.ac#L1700-L1702), we should be able to `--disable-universal` to avoid patching.
