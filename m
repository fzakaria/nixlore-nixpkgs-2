From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud24: init at 24.0.0
Date: Mon, 23 May 2022 15:37:09 +0000
Message-ID: <171736.c1134829783@nixpkgs.nixlore.dev>
In-Reply-To: <171736@nixpkgs.nixlore.dev>
References: <171736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171736#issuecomment-1134829783
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few attempts at fixing this:

- setting `nextcloud.phpPackage = pkgs.php80;` works, although I had to remove the twofactor_totp app and reinstall it manually
- manually editing `/var/lib/nextcloud/store-apps/twofactor_totp/appinfo/info.xml` and bumping the maximum supported php version to 8.1 also works
