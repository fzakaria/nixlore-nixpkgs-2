From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: switch default from gcc10 to gcc11
Date: Sat, 25 Jun 2022 20:35:03 +0000
Message-ID: <174282.c1166357537@nixpkgs.nixlore.dev>
In-Reply-To: <174282@nixpkgs.nixlore.dev>
References: <174282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174282#issuecomment-1166357537
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boehm-gc tests are broken on armv7l with gcc11: https://gist.github.com/misuzu/46c4eb4387676124054f7e20a252554b
Maybe related: https://github.com/ivmai/bdwgc/issues/428#issuecomment-1159126937
