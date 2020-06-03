From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: use php.ini for cron job as well
Date: Wed, 03 Jun 2020 10:32:55 +0000
Message-ID: <89392.c638109183@nixpkgs.nixlore.dev>
In-Reply-To: <89392@nixpkgs.nixlore.dev>
References: <89392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89392#issuecomment-638109183
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually reading through the code this already uses the custom `php` package which should include the proper `ini`. The issue may be here... https://github.com/mayflower/nixpkgs/blob/078cfc0926ffc5dcaa45b29cbbbb7451e0ff8a30/nixos/modules/services/web-apps/nextcloud.nix#L28
