From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.gnupg: init at 1.5.0
Date: Wed, 24 Nov 2021 12:34:46 +0000
Message-ID: <147175.c977837134@nixpkgs.nixlore.dev>
In-Reply-To: <147175@nixpkgs.nixlore.dev>
References: <147175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147175#issuecomment-977837134
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @taikx4! I see this is your very first contribution to nixpkgs, welcome!

You'll need to add yourself to the maintainer list file, otherwise it will fail the evaluation due to the reference to your username that is missing in that list: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

You'll find the instructions on how it should be formatted at the top there, it doesn't have to be a separate pull request, it can be added as a separate commit to this pull request :slightly_smiling_face:
