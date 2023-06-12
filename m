From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: unpack phar archive to disable actions specific to it
Date: Mon, 12 Jun 2023 19:25:54 +0000
Message-ID: <237410.r1475660966@nixpkgs.nixlore.dev>
In-Reply-To: <237410@nixpkgs.nixlore.dev>
References: <237410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237410#pullrequestreview-1475660966
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm thankful for the effort into doing this, I don't think we should do that. The PHAR is a binary distribution by the vendor, we shouldn't start doing this. I believe we should let the phar untouched and if something has to be fixed, I think it should be in Composer directly.

Also, in https://github.com/NixOS/nixpkgs/pull/225401, you can find a version of composer built from the source.
