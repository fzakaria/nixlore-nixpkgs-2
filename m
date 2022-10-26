From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: 16.4 -> 16.5
Date: Wed, 26 Oct 2022 20:17:20 +0000
Message-ID: <197929.c1292605042@nixpkgs.nixlore.dev>
In-Reply-To: <197929@nixpkgs.nixlore.dev>
References: <197929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197929#issuecomment-1292605042
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please remove `-DCMAKE_BUILD_TYPE=Release` and `-GNinja` from `cmakeFlags`, they are implicitly set by cmake hook.

thanks, done!
