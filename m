From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_bin: rename from electron
Date: Mon, 27 Feb 2023 12:43:08 +0000
Message-ID: <218406.c1446262324@nixpkgs.nixlore.dev>
In-Reply-To: <218406@nixpkgs.nixlore.dev>
References: <218406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218406#issuecomment-1446262324
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further evaluation I decided to create a new PR from this -> https://github.com/NixOS/nixpkgs/pull/218608

In this PR I removed changes which changed `electron_XX` to `electron_XX-bin` in various packages.
If your goal is to build Electron from source and have it as a drop-in replacement, then the packages should not need to be pinned to binary versions, they could benefit from using the source version.
