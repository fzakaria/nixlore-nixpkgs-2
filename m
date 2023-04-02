From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 13.0.1 -> 14.0.0
Date: Sun, 02 Apr 2023 22:40:00 +0000
Message-ID: <224264.c1493457054@nixpkgs.nixlore.dev>
In-Reply-To: <224264@nixpkgs.nixlore.dev>
References: <224264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224264#issuecomment-1493457054
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tested on darwin and indeed the cargohash is different
https://github.com/NixOS/nixpkgs/pull/224411
looking at the cargo lock there is a linux-raw crate that looks like it wouldn't be included on darwin.
