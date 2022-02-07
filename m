From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin's stdenv bootstrap tools ship a broken libiconv.dylib
Date: Mon, 07 Feb 2022 23:06:05 +0000
Message-ID: <158331.c1032024449@nixpkgs.nixlore.dev>
In-Reply-To: <158331@nixpkgs.nixlore.dev>
References: <158331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158331#issuecomment-1032024449
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened a PR with a workaround in the bootstrap tools build for now so this doesn't happen the next time someone bumps `hello`: https://github.com/NixOS/nixpkgs/pull/158517
