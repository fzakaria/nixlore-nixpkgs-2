From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Sun, 15 May 2022 22:33:17 +0000
Message-ID: <173200.c1127067820@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1127067820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe these git commands need to be patched [with the same workaround we used in Nix](https://github.com/NixOS/nix/pull/6440) to support the latest git version in conjunction with repos owned by other users (e.g. Nix store):

https://github.com/flutter/flutter/blob/36f9a186bfb162ff7689e73866b3de6a8a6fbcb9/packages/flutter_tools/lib/src/version.dart#L79
