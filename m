From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Thu, 31 Aug 2023 16:02:01 +0000
Message-ID: <252244.rc1311860555@nixpkgs.nixlore.dev>
In-Reply-To: <252244.rc1311735292@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev> <252244.rc1311735292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#discussion_r1311860555
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport_noescape_noop.h b/pkgs/applications/editors/emacs/macport_noescape_noop.h
> @@ -0,0 +1,31 @@
> +#ifndef NOESCAPE_NOOP_H_

I am doing so — figuring out what is happening with the Homebrew build first so I get a concrete diagnosis for the maintainer.
