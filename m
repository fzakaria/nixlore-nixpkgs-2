From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Sun, 09 Oct 2022 12:28:38 +0000
Message-ID: <193081.c1272531980@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1272531980
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix built portable services don't make much sense on nix itself (except for testing maybe?) since you can just use nix natively to build your service.

Testing & development of services as well as the ability to build somewhat isolated services (via profiles) which can be re-evaluated and -build without having to rebuild your whole host configuration at once. This could speed things up considerably for some use cases - especially if we going to add support for portable services from a directory (without using squashfs).
