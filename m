From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Mon, 18 Oct 2021 18:15:54 +0000
Message-ID: <142015.c946037995@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-946037995
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, this all should be M and made configurable.

Boards without any graphical output (except serial) don't need to have all the drm stuff in their initrd.
