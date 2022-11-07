From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: allow build on systems without avahi
Date: Mon, 07 Nov 2022 11:39:33 +0000
Message-ID: <199959.c1305480320@nixpkgs.nixlore.dev>
In-Reply-To: <199959@nixpkgs.nixlore.dev>
References: <199959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199959#issuecomment-1305480320
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code LGTM. However, the PR/commit title should not be about unbreaking, but about making avahi an optional dependency. To unbreak anything, one has to `callPackage` with `avahiSupport = false`.
