From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: unpack phar archive to disable actions specific to it
Date: Mon, 12 Jun 2023 19:56:46 +0000
Message-ID: <237410.c1587990745@nixpkgs.nixlore.dev>
In-Reply-To: <237410@nixpkgs.nixlore.dev>
References: <237410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237410#issuecomment-1587990745
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fine by me, this was mostly a dirty hack just to see if it was possible.

> The PHAR is a binary distribution by the vendor, we shouldn't start doing this. I believe we should let the phar untouched and if something has to be fixed, I think it should be in Composer directly.

We are already rewraping the phar so it can find PHP properly, this change does not really do more than what is already done. Phar are nothing else than a dedicated archive format ¯\_(ツ)_/¯
