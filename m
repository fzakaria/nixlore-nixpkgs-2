From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptopp: run configure.sh before make
Date: Mon, 01 Mar 2021 00:25:45 +0000
Message-ID: <114707.c787557139@nixpkgs.nixlore.dev>
In-Reply-To: <114707@nixpkgs.nixlore.dev>
References: <114707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114707#issuecomment-787557139
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This managed to break `aarch64-linux`, so I amended to only apply on Darwin.
