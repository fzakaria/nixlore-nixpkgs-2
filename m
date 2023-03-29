From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: prepend to ISO menu labels
Date: Wed, 29 Mar 2023 09:12:10 +0000
Message-ID: <223610.c1488224904@nixpkgs.nixlore.dev>
In-Reply-To: <223610@nixpkgs.nixlore.dev>
References: <223610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223610#issuecomment-1488224904
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, that was sloppy. Thanks for the catch, @RaitoBezarius and @pennae!

The use-case is that I would like to be able to specify either `<distroName> Installer` or `Install <distroName>`. And for NixOS it should indeed default to empty. I use the option in [Trilby](https://github.com/ners/trilby).
