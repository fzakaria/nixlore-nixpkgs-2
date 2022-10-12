From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: use non-EGL version of wxWidgets.
Date: Wed, 12 Oct 2022 10:54:05 +0000
Message-ID: <194021.c1275971384@nixpkgs.nixlore.dev>
In-Reply-To: <194021@nixpkgs.nixlore.dev>
References: <194021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194021#issuecomment-1275971384
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried running nixpkgs-review, sadly doing so reliably OOMs my 64G machine grimacing . Did verify that super-slicer and super-slicer-latest rebuild correctly, however.

oh yeah that can happen if you are trying to build two superslicers at the same time)

you can use `-p name-regex` to only select one package to build
