From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: 1.15.0 -> 1.16.0
Date: Sun, 24 Sep 2023 20:52:17 +0000
Message-ID: <256878.c1732666757@nixpkgs.nixlore.dev>
In-Reply-To: <256878@nixpkgs.nixlore.dev>
References: <256878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256878#issuecomment-1732666757
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error that I got in OfBorg is because `libretro.mame2016` is taking too long to build (it has parallel building disabled because of build issues), but building it locally is fine.
