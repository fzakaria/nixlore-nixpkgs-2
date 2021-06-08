From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-engineio: 4.0.0 -> 4.2.0
Date: Tue, 08 Jun 2021 21:01:54 +0000
Message-ID: <126186.c857143573@nixpkgs.nixlore.dev>
In-Reply-To: <126186@nixpkgs.nixlore.dev>
References: <126186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126186#issuecomment-857143573
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a new failure for `aioambient` on macos 10.15 & nixos x86_64.

```
E           aioambient.errors.WebsocketError: One or more namespaces failed to connect
```
