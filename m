From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2.6.5 -> 2.7.0
Date: Wed, 26 May 2021 23:32:15 +0000
Message-ID: <124505.c849187658@nixpkgs.nixlore.dev>
In-Reply-To: <124505@nixpkgs.nixlore.dev>
References: <124505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124505#issuecomment-849187658
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://meta.discourse.org/t/restoring-backup-fails-in-win10-ubuntu-development-environment/86893/12 found this post with the same error message, I think it may be different versions of postgresql.

Exporting server docker container
```
# /usr/lib/postgresql/13/bin/postmaster --version
postgres (PostgreSQL) 13.2 (Debian 13.2-1.pgdg100+1)
```

Importing NixOS server

```
/nix/store/b264ng9g5dnsqjcwyz226cyd2zp29vm3-postgresql-9.6.21/bin/postgres
```

It seems like it would be good (maybe required) to keep the postgresql version in sync with the docker version.
