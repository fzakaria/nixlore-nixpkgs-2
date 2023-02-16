From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Thu, 16 Feb 2023 14:06:13 +0000
Message-ID: <215330.c1433141558@nixpkgs.nixlore.dev>
In-Reply-To: <215330@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#issuecomment-1433141558
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks it works, but why is it off by default? For users who don't use notmuch it doesn't really matter if its on or off (maybe a few MB?), but for people using notmuch it's a bit painful since they have to compile himalaya from source instead of fetching it from the binary cache - and while Rust is an awesome language, the compilation times are unfortunately quite slow.
