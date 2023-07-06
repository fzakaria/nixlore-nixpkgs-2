From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Thu, 06 Jul 2023 17:28:07 +0000
Message-ID: <239833.c1624052147@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1624052147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then we should remove the automatic switch on state version and force sqlite users to configure it themselves. The fact that we default to this behavior makes it a little our responsibility

Which behavior specifically?

Also, sqlite is the upstream default as well:

> Do note however that the database defaults to SQLite, which is not recommended for production usage.

(source: https://matrix-org.github.io/synapse/latest/usage/configuration/config_documentation.html)
