From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chirp: Crash on opening or saving files
Date: Mon, 17 Apr 2023 01:59:15 +0000
Message-ID: <226524.c1510582973@nixpkgs.nixlore.dev>
In-Reply-To: <226524@nixpkgs.nixlore.dev>
References: <226524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226524#issuecomment-1510582973
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Adding wrapGAppshook to nativebuildInputs as well as the above change seems to fix it.
