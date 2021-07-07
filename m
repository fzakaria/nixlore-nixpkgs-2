From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] gitlab: 13.12.4 -> 14.0.5
Date: Wed, 07 Jul 2021 14:10:40 +0000
Message-ID: <128964.c875638194@nixpkgs.nixlore.dev>
In-Reply-To: <128964@nixpkgs.nixlore.dev>
References: <128964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128964#issuecomment-875638194
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assuming I am running PostgreSQL 12, on 21.05, with GitLab previously enabled? How does the upgrade path look like?

With PostgreSQL 12 you would not have to do anything other than deploy with the new nixpkgs version. But I assume you actually meant with PostgreSQL 11: For that you would have to set `services.postgresql.package` to `pkgs.postgresql_12` or `pkgs.postgresql_13` and migrate the database state as described in the manual.
