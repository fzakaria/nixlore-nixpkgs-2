From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Sat, 03 Dec 2022 07:10:03 +0000
Message-ID: <203938.c1336101278@nixpkgs.nixlore.dev>
In-Reply-To: <203938@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#issuecomment-1336101278
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  explicitly include options that are either important

- override_local_dns is a key feature so my vote is to include?
- we have `log.level` ... undecided if to include `log.format`

https://user-images.githubusercontent.com/127353/205429446-13751fef-69fb-4310-855c-85a753b59078.png

A downside of RFC42 is it reduces discovery of options. I often head to https://search.nixos.org -> options and search for config options. Having items listed there highlights that the option is configurable.
