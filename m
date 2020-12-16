From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] lxqt: update to version 0.16.0
Date: Wed, 16 Dec 2020 20:06:10 +0000
Message-ID: <107027.c746932146@nixpkgs.nixlore.dev>
In-Reply-To: <107027@nixpkgs.nixlore.dev>
References: <107027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107027#issuecomment-746932146
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it on a virtual machine and it looks good.

Except for issue https://github.com/NixOS/nixpkgs/issues/70780, which prevents correctly applying themes to the panel. This is an old issue which exists since LXQt was changed to use qt5's `mkDerivation`.
