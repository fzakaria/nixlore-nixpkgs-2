From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: use php.ini for cron job as well
Date: Mon, 13 Jul 2020 15:21:20 +0000
Message-ID: <89392.c657623875@nixpkgs.nixlore.dev>
In-Reply-To: <89392@nixpkgs.nixlore.dev>
References: <89392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89392#issuecomment-657623875
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann is this happening on 20.03? On 20.03 the PHP package in use is `phpPackage = pkgs.php73;` while the new `php.buildEnv` API is used on `master` to configure the package used for `nextcloud-cron`.
