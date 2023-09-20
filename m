From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pillow: 10.0.0 -> 10.0.1
Date: Wed, 20 Sep 2023 21:17:31 +0000
Message-ID: <255858.c1728439470@nixpkgs.nixlore.dev>
In-Reply-To: <255858@nixpkgs.nixlore.dev>
References: <255858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255858#issuecomment-1728439470
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release addresses CVE-2023-4863, by providing an updated install script and updated wheels to include libwebp 1.3.2, preventing a potential heap buffer overflow in WebP.

But we don't use these wheels do we? So it doesn't have any security impact?
