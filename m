From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bat: Add update script
Date: Tue, 17 Nov 2020 20:44:56 +0000
Message-ID: <104072.c729203429@nixpkgs.nixlore.dev>
In-Reply-To: <104072@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072#issuecomment-729203429
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see anything about the way bat is written that would stop it from getting updated by r-ryantm. The last time it tried to update it was in May and it stopped early because there was already an open PR for the update.

This update script looks more complicated than necessary. Can we look for other Rust packages that already have updatescripts? https://github.com/Mic92/nix-update/ supports rust updates by the way.
