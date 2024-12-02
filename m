From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add toIntBase function to parse hex and octal integer strings
Date: Mon, 02 Dec 2024 06:57:01 +0000
Message-ID: <187945.c2510719771@nixpkgs.nixlore.dev>
In-Reply-To: <187945@nixpkgs.nixlore.dev>
References: <187945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187945#issuecomment-2510719771
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be a builtin and done in C++ instead?

No, the builtin would have to be backported to all Nix versions (and Nix forks) supported by nixpkgs.

The new function seems useful and the implementation reasonable.
