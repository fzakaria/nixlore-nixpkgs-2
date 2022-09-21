From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTux: set meta.mainProgram
Date: Wed, 21 Sep 2022 10:13:43 +0000
Message-ID: <192095.c1253495375@nixpkgs.nixlore.dev>
In-Reply-To: <192095@nixpkgs.nixlore.dev>
References: <192095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192095#issuecomment-1253495375
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirmed by running `nix run .#superTux` on a local checkout.

Thank you for the confirmation. For other occasions, if you dont want to deal with a local checkout, you can also test it like so:

```
nix run github:NixOS/nixpkgs/pull/192095/merge#superTux
```
