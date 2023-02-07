From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Tue, 07 Feb 2023 22:55:13 +0000
Message-ID: <214869.c1421581969@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#issuecomment-1421581969
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `buildNpmPackage` uses its own fetcher at `pkgs/build-support/node/fetch-npm-deps`.

That does improve matters, but I'm sure it will need breaking maintenance at some point.
