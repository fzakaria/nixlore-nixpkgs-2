From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: Automatic db backup service
Date: Fri, 25 Nov 2022 17:27:02 +0000
Message-ID: <202180.c1327735626@nixpkgs.nixlore.dev>
In-Reply-To: <202180@nixpkgs.nixlore.dev>
References: <202180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202180#issuecomment-1327735626
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only feature I'm missing is automatic removal of older backups.

I stand corrected, `services.postgresqlBackup` does have a primitive way to keep one older backup and delete all others. I changed this now to use `services.postgresqlBackup` exclusively, and yes, it's very little code suddenly.
