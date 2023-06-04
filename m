From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Sun, 04 Jun 2023 08:39:34 +0000
Message-ID: <222229.c1575469934@nixpkgs.nixlore.dev>
In-Reply-To: <222229@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#issuecomment-1575469934
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like having `fonts.fontconfig.subpixel.rgba = "rgb";` alone is enough to trigger config generation failure.
