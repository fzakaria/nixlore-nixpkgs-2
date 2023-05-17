From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Wed, 17 May 2023 14:10:14 +0000
Message-ID: <231502.c1551470670@nixpkgs.nixlore.dev>
In-Reply-To: <231502@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#issuecomment-1551470670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you link where it hardcodes it?

https://github.com/majewsky/portunus/blob/master/internal/core/utils.go#L35-L36

The application does not support any other password hashing algorithm and has no migration paths to new ones. I got this confirmed by the author.
