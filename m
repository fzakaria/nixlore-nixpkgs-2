From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: switch to slapd.d configuration with structured settings
Date: Sun, 16 Aug 2020 17:03:04 +0000
Message-ID: <94610.c674551299@nixpkgs.nixlore.dev>
In-Reply-To: <94610@nixpkgs.nixlore.dev>
References: <94610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94610#issuecomment-674551299
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it not include the schemas?

```
╭─[~/result]─joerg@eve
╰─ % sudo /nix/store/r5zff1swk044mjcx69k141i7f28rkn4s-openldap-2.4.50/bin/slaptest -f /nix/store/v1q6gl85rim8s9f1xbgna5h4yjkr35x3-slapd.conf -F /etc/openldap/slapd.d

config file testing succeeded

╭─[~/result]─joerg@eve
╰─ % sudo /nix/store/r5zff1swk044mjcx69k141i7f28rkn4s-openldap-2.4.50/bin/slaptest -u -F /etc/openldap/slapd.d
5f39668c olcObjectClasses: value #0 olcObjectClasses: ObjectClass not found: "uidObject"
5f39668c config error processing cn=config: olcObjectClasses: ObjectClass not found: "uidObject"
slaptest: bad configuration directory!
```
