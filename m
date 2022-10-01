From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [UPDATE] catppuccin-gtk: unstable-2022-02-24 -> 0.2.7
Date: Sat, 01 Oct 2022 12:17:55 +0000
Message-ID: <193769.c1264348546@nixpkgs.nixlore.dev>
In-Reply-To: <193769@nixpkgs.nixlore.dev>
References: <193769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193769#issuecomment-1264348546
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more closely I see that themes resulting from the nix package don't line up with the ones from the GitHub release.

Here we've got names like "Catppuccin-Purple" and "Catppuccin-Purple-Dark", upstream (pre-packaged) the names are "Catppuccin-Latte-Muave" and "Catppuccin-Mocha-Muave". In this case, I presume they can be inter-changed but others such as "Catppuccin-Frappe-Muave" and "Catppuccin-Macchiato-Muave" seem to be missing.

I presume this is an upstream bug (no way to build the pre-packaged versions).  Perhaps you could simply grab the pre-packaged themes instead of building them?
