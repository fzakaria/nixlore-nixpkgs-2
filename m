From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: fix 5.65 compile on darwin
Date: Mon, 29 Aug 2022 20:14:02 +0000
Message-ID: <188561.rc957754990@nixpkgs.nixlore.dev>
In-Reply-To: <188561.rc957098475@nixpkgs.nixlore.dev>
References: <188561@nixpkgs.nixlore.dev> <188561.rc957098475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188561#discussion_r957754990
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stunnel/stunnel_darwin_environ.patch b/pkgs/tools/networking/stunnel/stunnel_darwin_environ.patch
> @@ -0,0 +1,13 @@
> [...]
> +index 6a5aeb3..5449252 100644
> +--- a/src/client.c
> ++++ b/src/client.c
> +@@ -1399,7 +1399,7 @@ NOEXPORT SOCKET connect_local(CLI *c) { /* spawn local process */
> + 
> + #else /* standard Unix version */
> + 
> +-#ifndef HAVE_UNISTD_H

I'll open a PR there to try, but I see no merges in master so I'm not sure if it'll be taken.
