From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: Add update script
Date: Tue, 17 Nov 2020 19:34:26 +0000
Message-ID: <104072.r532714663@nixpkgs.nixlore.dev>
In-Reply-To: <104072@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072#pullrequestreview-532714663
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm's bot @r-ryantm seems to know how to update cargo packages already using [nixpkgs-update](https://github.com/ryantm/nixpkgs-update), as evidenced by https://github.com/NixOS/nixpkgs/pull/93033. Is there some reason we can't let it handle `bat` as well? I'm not sure what sort of delay there is when letting it deal with packages.

Or alternatively, is there any way to hook into its logic for the `updateScript`? I don't know if nixpkgs-update is available in any way from nixpkgs. Maybe once nix flakes is stable?
