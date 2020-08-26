From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Wed, 26 Aug 2020 07:20:27 +0000
Message-ID: <96223.c680706557@nixpkgs.nixlore.dev>
In-Reply-To: <96223@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#issuecomment-680706557
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And packages would be written like this?
```nix
{ stdenv, foo, bar
, static ? stdenv.targetPlatform.isStatic
}:
```
(So that they can be configured "individually" as well, though I expect most use cases will be _fully_ static builds anyway.)
