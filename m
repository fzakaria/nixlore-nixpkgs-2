From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Thu, 26 May 2022 14:33:11 +0000
Message-ID: <174578.c1138644273@nixpkgs.nixlore.dev>
In-Reply-To: <174578@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#issuecomment-1138644273
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to the discussion here https://github.com/NixOS/nixos-search/issues/485:

Is there any downside if we rename this to libreoffice-darwin in all-packages.nix because this derivation is completely different from the linux one?

The advantage would be a clear separation and visibility on https://search.nixos.org/packages.

Edit: I tried it out and decided against it because creating a separate darwin name for each derivation does not scale well. Besides, the visibility on https://search.nixos.org/packages can be achieved with a shared meta attribute while keeping the name libreoffice.
