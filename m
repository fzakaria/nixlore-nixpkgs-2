From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-full: Take failing evaluation of plugins into account when constructing closure
Date: Tue, 10 Aug 2021 18:38:16 +0000
Message-ID: <133297.c896224264@nixpkgs.nixlore.dev>
In-Reply-To: <133297@nixpkgs.nixlore.dev>
References: <133297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133297#issuecomment-896224264
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try replacing `throw` with `lib.warn` in #132755 as an alternative?
