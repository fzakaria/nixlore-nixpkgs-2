From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package priority doesn't work in `{build,nativeBuild}Inputs` of `mkShell`
Date: Tue, 09 Feb 2021 17:42:14 +0000
Message-ID: <112029.c776115787@nixpkgs.nixlore.dev>
In-Reply-To: <112029@nixpkgs.nixlore.dev>
References: <112029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112029#issuecomment-776115787
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the Nixpkgs manual:

> The priority of the package, used by nix-env to resolve file name conflicts between packages. See the Nix manual page for nix-env for details. Example: "10" (a low-priority package). 

Priority is not meant for how you're using it. The inputs ignore it, and add the items from the list in order to say `PATH`.
