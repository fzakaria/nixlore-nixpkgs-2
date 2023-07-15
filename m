From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sat, 15 Jul 2023 18:12:23 +0000
Message-ID: <225503.rc1264522039@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1161991858@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1161991858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1264522039
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -73,6 +225,11 @@ let
>            fi
>          '';
>        };
> +
> +      # tlshell is a GUI for tlmgr, which cannot be used in the Nix store

Marking as resolved, but only because it can be fixed later.
