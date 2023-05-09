From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd: use packaged libjaylink and jimtcl instead of bundled copies
Date: Tue, 09 May 2023 10:16:59 +0000
Message-ID: <230806.c1539868809@nixpkgs.nixlore.dev>
In-Reply-To: <230806@nixpkgs.nixlore.dev>
References: <230806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230806#issuecomment-1539868809
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This PR makes the openocd package unavailable on darwin, because `libjaylink` is not available for darwin.~

~Please include `libjaylink` only for Linux (`++ lib.optional stdenv.isDarwin libjaylink;`).~
