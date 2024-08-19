From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] wayland-scanner: split from wayland
Date: Mon, 19 Aug 2024 11:28:07 +0000
Message-ID: <214906.c2296346871@nixpkgs.nixlore.dev>
In-Reply-To: <214906@nixpkgs.nixlore.dev>
References: <214906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214906#issuecomment-2296346871
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was an issue with the upstream package picking from the wrong .pc file, which we exposed with the wayland-scanner split.

Fix in https://github.com/NixOS/nixpkgs/pull/335788.
