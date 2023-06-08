From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Thu, 08 Jun 2023 18:44:13 +0000
Message-ID: <206495.c1583156196@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1583156196
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some good news, with the exception of the camera, this now builds and runs for me!

The camera works for me at least. Any logs with `--debug 5`?

There is [a tiny patch](https://github.com/bambulab/BambuStudio/pull/1906) to fix the `wxTranslations::Get()` segfault, but otherwise it's a simple bump.
