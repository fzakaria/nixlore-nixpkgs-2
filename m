From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: init at 150_28
Date: Mon, 10 Oct 2022 20:57:38 +0000
Message-ID: <194656.c1273813198@nixpkgs.nixlore.dev>
In-Reply-To: <194656@nixpkgs.nixlore.dev>
References: <194656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194656#issuecomment-1273813198
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, AFAICT it supports multiple versions/names of openssl and just tries them in sequence - the absence of deprecated libs/symbols seems fine, the [library it uses](https://github.com/chrisd1100/libmatoya) just happens to have logging enabled so you can see its checks in the output.

Regardless, it does seem to operate fine with working SSL - I am using this to control machines without issue, hardware decoding even works on some of my machines (ish)!
