From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice + Langtool plugin: java.lang.NoClassDefFoundError: java/util/logging/Logger
Date: Wed, 16 Feb 2022 11:24:07 +0000
Message-ID: <160315.c1041387359@nixpkgs.nixlore.dev>
In-Reply-To: <160315@nixpkgs.nixlore.dev>
References: <160315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160315#issuecomment-1041387359
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I'm assuming this is caused by the following code.
>
>https://github.com/NixOS/nixpkgs/blob/a03ae0e6d078cfdbb8404c3bff3622bd4e2f1c57/pkgs/applications/office/libreoffice/default.nix#L27-L29

Hm, jre_minimal tests seem to confirm it; does adding "java.logging" there help?
