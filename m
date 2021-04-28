From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-wlr: add grim to PATH
Date: Wed, 28 Apr 2021 19:13:26 +0000
Message-ID: <120879.c828711944@nixpkgs.nixlore.dev>
In-Reply-To: <120879@nixpkgs.nixlore.dev>
References: <120879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120879#issuecomment-828711944
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we also have #120996 in parallel, so you might have to rebase your changes depending on which PR gets merged first.

I'm interested in having automated tests for this, I personally used the [D-Bus API](https://docs.flatpak.org/en/latest/portal-api-reference.html#gdbus-method-org-freedesktop-portal-Screenshot.Screenshot) directly, which we could automate, maybe even compare with a qemu screenshot, if possible.
