From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: on Darwin build machine, cross compiling to iOS simulator host fails with infinite recursion
Date: Wed, 04 Dec 2024 18:26:36 +0000
Message-ID: <177557.c2518216363@nixpkgs.nixlore.dev>
In-Reply-To: <177557@nixpkgs.nixlore.dev>
References: <177557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177557#issuecomment-2518216363
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295 has to say this:

> The stdenv provides a default SDK (the unversioned apple-sdk package). A different SDK can be used to change the SDK in use by adding it to your buildInputs (see the stdenv documentation for more details).

which, after a bit of searching, leads me here:

https://nixos.org/manual/nixpkgs/stable/#sec-darwin-troubleshooting
