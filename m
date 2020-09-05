From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config: add defaultPackages option
Date: Sat, 05 Sep 2020 14:46:53 +0000
Message-ID: <97171.c687620943@nixpkgs.nixlore.dev>
In-Reply-To: <97171@nixpkgs.nixlore.dev>
References: <97171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97171#issuecomment-687620943
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is there any reason to ever set defaultPackages to anything but an empty list? If "the default value or an empty list" are the only two valid options, should it maybe be a boolean in the first place?

@timokau good question. you would not set a different list. that's what `systemPackages` is for. but you might remove single packages from the list. @Infinisil want's to create an RFC for a better mechanism for that https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-678666565
