From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache opencv + gtk
Date: Thu, 02 Feb 2023 08:03:08 +0000
Message-ID: <165724.c1413300849@nixpkgs.nixlore.dev>
In-Reply-To: <165724@nixpkgs.nixlore.dev>
References: <165724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165724#issuecomment-1413300849
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use this from time to time and would profit from a cached gtk-enabled version. However, it seems like a developer-only thing to use opencv with GUI, so just adding a `pkgs.opencvWithGtk` package for caching (as @lucasew suggested) would be the right thing.
