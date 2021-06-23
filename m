From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "use sqlalchemy 1.3.x for mautrix-telegram"
Date: Wed, 23 Jun 2021 19:00:51 +0000
Message-ID: <127707.c867084462@nixpkgs.nixlore.dev>
In-Reply-To: <127707@nixpkgs.nixlore.dev>
References: <127707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127707#issuecomment-867084462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, building `mautrix-telegram.alembic` fails with
```
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'SQLAlchemy':
  SQLAlchemy 1.4.16 (/nix/store/j79ir7r6l67l212ffsissjggpp2hmxs6-python3.8-SQLAlchemy-1.4.16/lib/python3.8/site-packages)
  SQLAlchemy 1.3.23 (/nix/store/n9v3gbh414g59c7dcwjbv4qjl172hwb4-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
builder for '/nix/store/gxn12ml89c4wfqzgny6yici6i4barisx-python3.8-alembic-1.5.8.drv' failed with exit code 1
```
You're welcome for fixing this properly and thank you for avoiding non-solutions in the future!
