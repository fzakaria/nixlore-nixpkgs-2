From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Wed, 18 May 2022 11:35:02 +0000
Message-ID: <173439.c1129898237@nixpkgs.nixlore.dev>
In-Reply-To: <173439@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#issuecomment-1129898237
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # [    6.416490] openldap-pre-start[899]: ldif_read_record: include file:///nix/store/fd4w6k78gxrbvydcl0n0j27phrpbp3ir-openldap-2.6.2/etc/schema/core.ldif failed
```

but it is in

```
etc/openldap/schema/core.ldif
```

One more path to tune.
