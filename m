From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud24: init at 24.0.0
Date: Mon, 23 May 2022 14:38:05 +0000
Message-ID: <171736.c1134761537@nixpkgs.nixlore.dev>
In-Reply-To: <171736@nixpkgs.nixlore.dev>
References: <171736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171736#issuecomment-1134761537
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer for others trying to upgrade in the near future : if you use the twofactor_totp app, users using TOTP will be locked out after the upgrade, because the app cannot be loaded (see https://github.com/nextcloud/twofactor_totp/issues/1192) since it's marked as incompatible with PHP 8.1
