From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 23 Feb 2023 17:02:07 +0000
Message-ID: <215750.c1442123796@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#issuecomment-1442123796
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Fixup](https://github.com/erikarvstedt/nixpkgs/commits/fix-paperless-ea-2)

As you have suggested, I have changed the directory for NLTK data to /var/cache/paperless/nltk but I also set `CacheDirectory = [ "paperless" ];`. The directory will be created automatically because of this. The NLTK downloader will then create the nltk subdirectory.
