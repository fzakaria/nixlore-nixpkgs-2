From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-git: fix strict eval
Date: Mon, 16 Aug 2021 03:13:38 +0000
Message-ID: <134281.c899183405@nixpkgs.nixlore.dev>
In-Reply-To: <134281@nixpkgs.nixlore.dev>
References: <134281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134281#issuecomment-899183405
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, aliases are disallowed in ofborg eval (since https://github.com/NixOS/ofborg/pull/250) and the purpose of the aliases is more for backwards compatibility so that we don't break e.g. users' configs/overlays.
