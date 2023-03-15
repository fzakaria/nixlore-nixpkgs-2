From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 13:20:14 +0000
Message-ID: <221318.c1470001076@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#issuecomment-1470001076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default log_config relies on the `JournalHandler` and the tests rely on `psycopg2` (by setting `database.name`) and both cases are proof that the provided environment works fine.
