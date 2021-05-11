From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add output `wheel`
Date: Tue, 11 May 2021 12:13:05 +0000
Message-ID: <122573.c838368563@nixpkgs.nixlore.dev>
In-Reply-To: <122573@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573#issuecomment-838368563
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In time I think wheel building should be separated from wheel installing. Until then, I think this is a useful change.

Do keep in mind that wheels can get big and these outputs are also stored on cache.nixos.org by hydra.
