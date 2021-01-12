From: "AndrewGMorgan" <AndrewGMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcap 2.27 -> 2.44: breaks security wrapper for cap_dac_override
Date: Tue, 12 Jan 2021 16:08:29 +0000
Message-ID: <108228.c758761357@nixpkgs.nixlore.dev>
In-Reply-To: <108228@nixpkgs.nixlore.dev>
References: <108228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108228#issuecomment-758761357
X-GitHub-Login: AndrewGMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output format did become more compact in 2.41. This default output format also changed with the resurrection of meaningful support for `all` in 2.29. That change is potentially more significant:

https://git.kernel.org/pub/scm/libs/libcap/libcap.git/commit/?id=afef3ef1c62613e1cac12a2bbec6017f7d5e033e

Note: the official sources for libcap are here: https://git.kernel.org/pub/scm/libs/libcap/libcap.git/
