From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix build for armv5tel
Date: Mon, 30 Jan 2023 21:12:30 +0000
Message-ID: <213635.c1409346531@nixpkgs.nixlore.dev>
In-Reply-To: <213635@nixpkgs.nixlore.dev>
References: <213635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213635#issuecomment-1409346531
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why ofborg is seeing a rebuild here.

IIRC nixos-install-tools pulls in a verbatim copy of lib, so any change to lib now causes a rebuild. :/
