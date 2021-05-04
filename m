From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keycloak: Revert databaseUsername behavior and document custom local database use
Date: Tue, 04 May 2021 16:55:36 +0000
Message-ID: <121689.c832092918@nixpkgs.nixlore.dev>
In-Reply-To: <121689@nixpkgs.nixlore.dev>
References: <121689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121689#issuecomment-832092918
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not currently. This applies to external databases, too - the `keycloak` database name is hard coded. It wouldn't be too hard to add an option for it, though.
