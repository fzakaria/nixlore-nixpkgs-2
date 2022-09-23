From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 15:14:51 +0000
Message-ID: <191369.rc978791353@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978713069@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978713069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978791353
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-archive-versions b/pkgs/common-updater/scripts/list-archive-versions
> @@ -0,0 +1,50 @@
> +#!/usr/bin/env bash
> +
> +# lists all available versions listed for a package in a site (http)
> +
> +archive=""  # archive url

I agree. I am going to change the script name and the variable name.
