From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: warn about use of inherited lib
Date: Mon, 01 Feb 2021 07:34:13 +0000
Message-ID: <111284.c770638988@nixpkgs.nixlore.dev>
In-Reply-To: <111284@nixpkgs.nixlore.dev>
References: <111284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111284#issuecomment-770638988
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> things like `==` forcing the thunks for otherwise unaccessed attributes

Could that be what's causing https://github.com/NixOS/nixpkgs/issues/109001?
