From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianoteq.standard-8: init at 8.1.1
Date: Mon, 17 Jul 2023 16:17:32 +0000
Message-ID: <243116.rc1265600359@nixpkgs.nixlore.dev>
In-Reply-To: <243116.rc1265575332@nixpkgs.nixlore.dev>
References: <243116@nixpkgs.nixlore.dev> <243116.rc1265575332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243116#discussion_r1265600359
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -41,18 +82,26 @@ let
>              }
>            fi
>          done
> +        install -Dm644 ${./pianoteq.svg} $out/share/icons/hicolor/scalable/apps/pianoteq.svg

It's on the Modartt forum behind a URL that doesn't look too stable.
