From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Wed, 28 Jun 2023 14:56:32 +0000
Message-ID: <239833.c1611600459@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1611600459
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, this just bit me. Figured a way to roll back with `overrideAttrs`, watch out - the build will run the whole Synapse test suite.

>This is an original software error,

There is an element of the packaging community failing to catch it and delivering broken software as "stable", though.
