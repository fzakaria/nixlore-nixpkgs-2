From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 09:36:55 +0000
Message-ID: <160960.rc810596411@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.1d880386ea53@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.1d880386ea53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810596411
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/icon.svg b/pkgs/games/multimc/icon.svg
> @@ -0,0 +1,353 @@
> +<?xml version="1.0" encoding="UTF-8" standalone="no"?>

It should not be necessary to store an icon in this package repository, especially if it is not considered FOSS. This should be fetched using a URL.
