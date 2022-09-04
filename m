From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 13:26:56 +0000
Message-ID: <189717.rc962314287@nixpkgs.nixlore.dev>
In-Reply-To: <189717.rc962312124@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev> <189717.rc962312124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#discussion_r962314287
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

Checked the manual for good measure and it says that it is only required for complex values, where some kind of evaluation needs to happen.
