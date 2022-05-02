From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: extraApps url file caching error
Date: Mon, 02 May 2022 19:04:58 +0000
Message-ID: <170719.c1115255376@nixpkgs.nixlore.dev>
In-Reply-To: <170719@nixpkgs.nixlore.dev>
References: <170719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170719#issuecomment-1115255376
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix caches downloads based on the hash. This is, if it already has something stored which matches the given `sha256`, then it won't try to download anything even if the URL is different.
