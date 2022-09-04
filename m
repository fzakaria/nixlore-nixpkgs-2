From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 13:13:50 +0000
Message-ID: <189717.rc962312458@nixpkgs.nixlore.dev>
In-Reply-To: <189717.rc962312124@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev> <189717.rc962312124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#discussion_r962312458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -181,6 +181,7 @@ in
>        example = literalExpression ''
>          {
>            PAPERLESS_OCR_LANGUAGE = "deu+eng";
> +          PAPERLESS_DBHOST = "/run/postgresql";

I thought that was exactly where `literalExpression` was supposed to be used. What makes you think otherwise?
