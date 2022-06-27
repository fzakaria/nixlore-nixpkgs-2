From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c: include lzma and snappy dependencies
Date: Mon, 27 Jun 2022 20:34:07 +0000
Message-ID: <167342.c1167858924@nixpkgs.nixlore.dev>
In-Reply-To: <167342@nixpkgs.nixlore.dev>
References: <167342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167342#issuecomment-1167858924
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lzma is an alias for xz and this breaks the build without aliases.
