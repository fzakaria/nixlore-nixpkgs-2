From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kresd: tell resolveconf to use local resolver
Date: Tue, 25 May 2021 15:07:23 +0000
Message-ID: <124391.r667950510@nixpkgs.nixlore.dev>
In-Reply-To: <124391@nixpkgs.nixlore.dev>
References: <124391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124391#pullrequestreview-667950510
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds OK.  I expect it's good to be consistent.  I can think of `./pdns-recursor.nix` as well.

The default overall seems like a good idea, even though there are some unpleasant cases like #122843.  I expect those will be fixed by minor tweaks (I hope I can get back soon to look at it closer).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
