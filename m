From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage 2 init script (...) not found
Date: Sat, 15 Aug 2020 23:02:17 +0000
Message-ID: <95105.c674455720@nixpkgs.nixlore.dev>
In-Reply-To: <95105@nixpkgs.nixlore.dev>
References: <95105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95105#issuecomment-674455720
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When something can't be found, check your `hardware-configuration.nix`; mine was missing the entry for the dataset with the nix store. Closing now.
