From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Wed, 19 May 2021 08:41:07 +0000
Message-ID: <122324.c843883516@nixpkgs.nixlore.dev>
In-Reply-To: <122324@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#issuecomment-843883516
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For completeness sake; maybe also set meta.platform = platforms.all; as chia should be able to run on all of them.

:heavy_check_mark: 

> I'm not so sure about the cmake patches; is there not a built-in mechanism of overriding dependencies that are supposed to be fetched? They don't seem too unmaintainable though.

No. I'm not a CMake expert, but I haven't found anything from the reading I did. There is [precedent for using patches](https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/misc/crow-translate/dont-fetch-external-libs.patch) for that in the source tree, and I haven't found a tool or another way to proceed. I guess we're going to have to do it manually for now. It shouldn't break too often though.
