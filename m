From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Argos translation data as Nix packages
Date: Wed, 23 Aug 2023 05:53:33 +0000
Message-ID: <250863.c1689322568@nixpkgs.nixlore.dev>
In-Reply-To: <250863@nixpkgs.nixlore.dev>
References: <250863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250863#issuecomment-1689322568
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way argostranslate handles data files makes it really difficult to package. The only sane way to achieve this it to add support for this use-case to the upstream project, similarly to how whisper and whisper.cpp handles data files.
