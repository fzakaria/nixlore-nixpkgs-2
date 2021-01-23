From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Sat, 23 Jan 2021 00:54:25 +0000
Message-ID: <109407.c765804218@nixpkgs.nixlore.dev>
In-Reply-To: <109407@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#issuecomment-765804218
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need `lib.optionalBroken`? Since we already have `lib.optionalString`, it seems easier if we test `""` like `false`.
