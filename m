From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Fri, 03 Mar 2023 09:04:53 +0000
Message-ID: <156776.c1453198061@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1453198061
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I drop the withPerl flag completely

AFAICT from Googling around, the native version is preferred for modern OpenSSL, so I'd vote drop it.
