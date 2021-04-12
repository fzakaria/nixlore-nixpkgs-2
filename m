From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: patching out runtime variant detection, fix #114993
Date: Mon, 12 Apr 2021 15:53:15 +0000
Message-ID: <118490.rc611752218@nixpkgs.nixlore.dev>
In-Reply-To: <118490.rc609282611@nixpkgs.nixlore.dev>
References: <118490@nixpkgs.nixlore.dev> <118490.rc609282611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118490#discussion_r611752218
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/variant.patch b/pkgs/development/interpreters/racket/variant.patch
> @@ -0,0 +1,54 @@
> +diff --git racket/collects/setup/variant.rkt racket/collects/setup/variant.rkt

I think I could, this should save some patch lines :)
Will check results later when build finish
