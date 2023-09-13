From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter.buildFlutterApplication is limited to linux building.
Date: Wed, 13 Sep 2023 15:58:59 +0000
Message-ID: <254830.c1717909680@nixpkgs.nixlore.dev>
In-Reply-To: <254830@nixpkgs.nixlore.dev>
References: <254830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254830#issuecomment-1717909680
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try the various [Override mechanisms](https://nixos.org/manual/nixpkgs/stable/#chap-overrides), especially `overrideAttrs`? It sounds like that'd work.
