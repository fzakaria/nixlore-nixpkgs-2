From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 17:27:29 +0000
Message-ID: <94610.c674553995@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674553995
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the schemas are correctly included by openldap.
It is just my own schemas that need to be move first into the schema domain or they cannot pick up the included schemas.

[config.ldif.txt](https://github.com/NixOS/nixpkgs/files/5081145/config.ldif.txt)
