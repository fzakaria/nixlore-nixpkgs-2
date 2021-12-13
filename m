From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot: added requiresPin option for fido2luks
Date: Mon, 13 Dec 2021 09:42:26 +0000
Message-ID: <143981.c992281120@nixpkgs.nixlore.dev>
In-Reply-To: <143981@nixpkgs.nixlore.dev>
References: <143981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143981#issuecomment-992281120
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this PR as after some consideration, https://github.com/NixOS/nixpkgs/pull/149241 is the best solution since it follows the current other implementations in `luksroot.nix` more closely. We also fixed any other potential weaknesses in fido2luks and other integrations.

https://github.com/NixOS/nixpkgs/pull/149241 has my blessing! :love_letter:
