From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-fzf: 2020-05-24 -> 2020-07-26
Date: Mon, 28 Dec 2020 15:54:28 +0000
Message-ID: <107772.rc549396126@nixpkgs.nixlore.dev>
In-Reply-To: <107772.patch.0cf9d539be20@nixpkgs.nixlore.dev>
References: <107772@nixpkgs.nixlore.dev> <107772.patch.0cf9d539be20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107772#discussion_r549396126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix b/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
> @@ -4,12 +4,13 @@ assert stdenv.lib.asserts.assertOneOf "fzf" fzf.pname [ "fzf" "skim" ];
> [...]
> +
>    src = fetchFromGitHub {
>      owner = "andreyorst";
>      repo = "fzf.kak";
> -    rev = "b2aeb26473962ab0bf3b51ba5c81c50c1d8253d3";
> -    sha256 = "0bg845i814xh4y688p2zx726rsg0pd6nb4a7qv2fckmk639f4wzc";
> +    rev = "f23daa698ad95493fbd675ae153e3cac13ef34e9";
> +    hash = "sha256-BfXHTJ371ThOizMI/4BAbdJoaltGSP586hz4HqX1KWA=";

Did this hash change?
