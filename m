From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of extra-utils (in stage-1) fails
Date: Thu, 01 Dec 2022 17:18:46 +0000
Message-ID: <203780.c1334099002@nixpkgs.nixlore.dev>
In-Reply-To: <203780@nixpkgs.nixlore.dev>
References: <203780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203780#issuecomment-1334099002
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woohoo! That was the problem. Fixed with `nix store repair`. Build is successful now.
