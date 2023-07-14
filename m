From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 1.3.0 -> 1.3.1
Date: Fri, 14 Jul 2023 11:06:24 +0000
Message-ID: <240893.c1635699324@nixpkgs.nixlore.dev>
In-Reply-To: <240893@nixpkgs.nixlore.dev>
References: <240893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1635699324
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my pkg-config isn't very good, but there's some differences between 1.3.0 and 1.3.1 in the `*.pc` files https://github.com/webmproject/libwebp/commit/31c28db53c6fa3be7026212fdd1526280e3f0f52

seems link application bugs, see e.g. https://github.com/artemsen/swayimg/commit/bd3d6c838c699b876fd8c19b408c475eb47e17b6

edit: and here https://github.com/hpjansson/chafa/blob/a98c086b7b577a4870ca964b566b4ba563ef55ae/configure.ac#L153 needs patching. should probably report upstream
