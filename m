From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5_openssl_1_1: drop
Date: Wed, 02 Nov 2022 13:10:35 +0000
Message-ID: <199111.c1300384817@nixpkgs.nixlore.dev>
In-Reply-To: <199111@nixpkgs.nixlore.dev>
References: <199111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199111#issuecomment-1300384817
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only blocker for this is now mumble
See upstream issue for why openssl 3 support is not backported: https://github.com/mumble-voip/mumble/pull/5354
Shall we wait for a stable release or bump to an unstable version?
CC maintainers for suggestions, @infinisil @felixsinger
