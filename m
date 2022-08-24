From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doggo: init at 0.5.4
Date: Wed, 24 Aug 2022 00:01:04 +0000
Message-ID: <186894.rc953200346@nixpkgs.nixlore.dev>
In-Reply-To: <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
References: <186894@nixpkgs.nixlore.dev> <186894.patch.397ad93dd379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186894#discussion_r953200346
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/doggo/default.nix b/pkgs/tools/networking/doggo/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      meta = {
> +        homepage = "https://github.com/mr-karan/doggo";
> +        description = "Command-line DNS Client for Humans. Written in Golang";
> +        longDescription = ''
> +          doggo is a modern command-line DNS client (like dig) written in Golang.
> +          It outputs information in a neat concise manner and supports protocols like DoH, DoT, DoQ, and DNSCrypt as well
> +        '';
> +        license = licenses.gpl3Only;

Upstream includes [LICENSE](https://github.com/mr-karan/doggo/blob/v0.5.4/LICENSE) which seems to be GPL 3.0, but the [readme](https://github.com/mr-karan/doggo/blob/v0.5.4/README.md) has a notice for apgl3Plus: 

> This program is free software: you can redistribute it and/or modify it under the terms of the GNU Affero General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.

My guess is they wanted gpl3Plus, but that's a *guess*, and maybe someone should ask them. Other than that, I don't have any specific suggestions for changing this line.
