From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Tue, 25 Aug 2020 10:18:39 +0000
Message-ID: <91213.c679938103@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-679938103
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Removing perl is pointless, since we still depend on perl in the base system.

as said above, that changes hopefully in the future

>`strace` is IMHO an indispensable debugging tool.

it is not needed for the system to run, so `requiredPackages` is at least the wrong place. i suggested to add a `defaultPackages` with packages a user would expect from a minimal linux. we can discuss if strace and perl belong in this categorie

https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-678659550
