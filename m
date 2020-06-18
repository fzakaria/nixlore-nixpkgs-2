From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 18 Jun 2020 00:24:36 +0000
Message-ID: <90430.c645695894@nixpkgs.nixlore.dev>
In-Reply-To: <90430@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#issuecomment-645695894
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing dependency is part of the package [newt](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/newt/default.nix).

The package includes a python library (a single python file `snack.py`) that is not available in the package output.
 
I'm not sure how to make this library available to `byobu-config`.
