From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keycloak: Revert databaseUsername behavior and document custom local database use
Date: Tue, 04 May 2021 17:49:24 +0000
Message-ID: <121689.c832127289@nixpkgs.nixlore.dev>
In-Reply-To: <121689@nixpkgs.nixlore.dev>
References: <121689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121689#issuecomment-832127289
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the database name option can certainly be added, but I still don't think it's a good idea to have the provisioned database name and username be custimizable, since there are so many caveats to it. Essentially, you either choose to have something provisioned for you with a strong guarantee that the setup will work, or you set it up yourself and then you're on your own. The people who want / need custom names are probably already be pretty familiar with their database of choice, so setting it up manually should be a piece of cake for them.
