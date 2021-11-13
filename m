From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Linux 5.15 backport
Date: Sat, 13 Nov 2021 07:02:02 +0000
Message-ID: <144361.c967795178@nixpkgs.nixlore.dev>
In-Reply-To: <144361@nixpkgs.nixlore.dev>
References: <144361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144361#issuecomment-967795178
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even the default won't build
> error: unused option: CIFS_WEAK_PW_HASH

... which started blocking the nixos-21.05 channel.
