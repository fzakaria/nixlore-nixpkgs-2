From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Mon, 28 Sep 2020 09:58:35 +0000
Message-ID: <98734.rc495824450@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495824450
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1482,29 +1482,29 @@ If you need to change a package's attribute(s) from `configuration.nix` you coul
>    nixpkgs.config.packageOverrides = super: {
>      python = super.python.override {
>        packageOverrides = python-self: python-super: {
> -        zerobin = python-super.zerobin.overrideAttrs (oldAttrs: {

Wow, didn't know zerobin had such a prominent presence in the docs :D
