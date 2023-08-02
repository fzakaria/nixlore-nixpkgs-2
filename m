From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_jsonschema: init at unstable-2023-07-23
Date: Wed, 02 Aug 2023 15:39:27 +0000
Message-ID: <246803.c1662441877@nixpkgs.nixlore.dev>
In-Reply-To: <246803@nixpkgs.nixlore.dev>
References: <246803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246803#issuecomment-1662441877
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small caveat, evert minor update of pgrx is a breaking change and is not compatible with the previous one. I have held on adding pg_graphql so far for that reason. The problem is that adding an extension will break anytime pgrx gets updated.

Ive messaged the maintainer of pgrx and he said he will reach out when it stabilizes.

Im not sure what is best to do here, since the next pgrx update is coming soon. Also maintaining several versions might be a little painful.

Let me know what you feel is best.

(Also the work on pgrx was done by someone else when it was named pgx, ive litterally done nothing on this).
