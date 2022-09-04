From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wasmtime: backport to release-22.05
Date: Sun, 04 Sep 2022 09:42:25 +0000
Message-ID: <187902.c1236299734@nixpkgs.nixlore.dev>
In-Reply-To: <187902@nixpkgs.nixlore.dev>
References: <187902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187902#issuecomment-1236299734
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The manual requires you to use git cherry-pick -x in backports.

Missed that, first time backporting. Thank you. Done :)

> constitute a breaking change?

We briefly discussed this on the chat; given rust is vendored in nixpkgs this should not constitute an issue. Being completely strict it would be a breaking change, but I think it does not apply strictly given rust dependencies are vendored.

cc/ @symphorien
