From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set SOURCE_DATE_EPOCH to a value python supports
Date: Mon, 08 Jun 2020 21:37:33 +0000
Message-ID: <89794.c640901176@nixpkgs.nixlore.dev>
In-Reply-To: <89794@nixpkgs.nixlore.dev>
References: <89794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89794#issuecomment-640901176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is handled for python packages using the `ensureNewerSourcesForZipFilesHook`, should be used by default if `buildPython{Packages,Application}` is used as the mkDerivation helper.

Well. it is sort of annoying so and it is not added when you add python to buildInputs.
