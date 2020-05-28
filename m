From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage: replace radare2+jq with readelf+awk+sha256sum
Date: Thu, 28 May 2020 20:03:02 +0000
Message-ID: <89122.c635566141@nixpkgs.nixlore.dev>
In-Reply-To: <89122@nixpkgs.nixlore.dev>
References: <89122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89122#issuecomment-635566141
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when would the existing radare based code fail?

$ appimage-run "Any Filename With Spaces.AppImage"
sha256 = "aab46b385ff90486013b44e719e12f4f351dbe125d7a3124569b9fba3bbfd9b8";
Cannot find 'elf_header' format.
