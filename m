From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Wed, 15 Dec 2021 01:35:31 +0000
Message-ID: <147107.rc769176646@nixpkgs.nixlore.dev>
In-Reply-To: <147107.rc762509797@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.rc762509797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r769176646
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +
> +      remove_line_matching() {
> +        sed "s|.*$2.*||g" -r -i "$1"
> +      }
> +
> +      replace_line_matching() {
> +        sed "s|.*$2.*|$3|g" -r -i "$1"
> +      }

Ah yes
