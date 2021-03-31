From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimon-ng: drop qt4
Date: Wed, 31 Mar 2021 19:43:25 +0000
Message-ID: <118145.c811390979@nixpkgs.nixlore.dev>
In-Reply-To: <118145@nixpkgs.nixlore.dev>
References: <118145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118145#issuecomment-811390979
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can see the binary is not even linked against any Qt library. I think we can remove qt completely here. However, it needs  `xorg.libX11` in the `buildInputs` explicitly then.
