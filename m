From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssb-patchwork 3.17.7 crashing when clicking on icon "Chose profile image..."
Date: Mon, 23 Nov 2020 13:16:00 +0000
Message-ID: <93246.c732154798@nixpkgs.nixlore.dev>
In-Reply-To: <93246@nixpkgs.nixlore.dev>
References: <93246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93246#issuecomment-732154798
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out. This issue is however a duplicate of https://github.com/NixOS/nixpkgs/issues/76743

Potential fix:

- https://github.com/NixOS/nixpkgs/pull/83705

I currently work around that by lauching ssb-patchwork from a terminal. It seems to inject the appropriate gsettings schema.

Help welcome :)
