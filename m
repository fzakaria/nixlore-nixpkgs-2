From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: make pkgsMusl a no-op
Date: Sun, 01 May 2022 08:06:50 +0000
Message-ID: <136549.c1114164820@nixpkgs.nixlore.dev>
In-Reply-To: <136549@nixpkgs.nixlore.dev>
References: <136549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136549#issuecomment-1114164820
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this whole contraption is conditional on useMusl anyway, so if we stop setting useMusl for glibc linux, it should gracefully use static glibc instead.
