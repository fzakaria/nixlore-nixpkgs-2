From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.2.2 -> 1.3.0
Date: Tue, 06 Apr 2021 11:54:56 +0000
Message-ID: <118419.c814060200@nixpkgs.nixlore.dev>
In-Reply-To: <118419@nixpkgs.nixlore.dev>
References: <118419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118419#issuecomment-814060200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well luxcorerender doesn't seem to [support openimagedenoise above 1.2.1](https://github.com/LuxCoreRender/LuxCore/pull/482#issuecomment-744343949). Neither using the latest luxcorerender commit nor adding the patch of the linked PR fixes the build.

We could split off openimagedenoise 1.2.X and keep it until it is required or override the version in luxcorerender if it is the only package that needs an older version.
