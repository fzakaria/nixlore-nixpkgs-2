From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perceptualdiff broken on darwin
Date: Tue, 04 May 2021 03:11:24 +0000
Message-ID: <121550.c831658643@nixpkgs.nixlore.dev>
In-Reply-To: <121550@nixpkgs.nixlore.dev>
References: <121550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121550#issuecomment-831658643
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is described in https://nixos.org/manual/nixpkgs/stable/#sec-darwin:

> On Darwin, libraries are linked using absolute paths, libraries are resolved by their `install_name` at link time. Sometimes packages won't set this correctly causing the library lookups to fail at runtime. This can be fixed by adding extra linker flags or by running `install_name_tool -id` during the `fixupPhase`.
