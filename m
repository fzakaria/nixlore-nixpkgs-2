From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: `prepareImport`, nixos: import the flake default module
Date: Mon, 24 Oct 2022 13:30:07 +0000
Message-ID: <197215.c1289038965@nixpkgs.nixlore.dev>
In-Reply-To: <197215@nixpkgs.nixlore.dev>
References: <197215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197215#issuecomment-1289038965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of https://github.com/NixOS/nixpkgs/pull/197547

This solution was too powerful. It allowed the preprocessing function to be abused, making modules harder to understand, because a module system application could add crazy logic to the imports preprocessing function.
