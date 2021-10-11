From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: resolve wrapper load-path at build time
Date: Mon, 11 Oct 2021 09:11:29 +0000
Message-ID: <141186.r775991038@nixpkgs.nixlore.dev>
In-Reply-To: <141186@nixpkgs.nixlore.dev>
References: <141186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141186#pullrequestreview-775991038
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like a nice optimization, especially when using many packages. Tested by building `emacs.pkgs.withPackages (epkgs: [ epkgs.evil epkgs.magit ])` which works as expected.

Reviewed-by: talyz <talyz@users.noreply.github.com>
