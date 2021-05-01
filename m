From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove thin provisioning tools dependency from lvm2
Date: Sat, 01 May 2021 15:10:55 +0000
Message-ID: <121389.c830647581@nixpkgs.nixlore.dev>
In-Reply-To: <121389@nixpkgs.nixlore.dev>
References: <121389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121389#issuecomment-830647581
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A proper fix is here:
> #46541

AFAIR that has basically hit master through #93024. This PR doesn't look like it'll break anything, but  
> thin provisoning is broken with or without this change:

is objectively wrong, because I run literally dozens of NixOS systems from lvm thin volumes.

EDIT: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/lvm.nix#L44 for reference.
