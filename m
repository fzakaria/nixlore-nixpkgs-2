From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/apache-httpd: remove extra line in phpIni
Date: Wed, 16 Jun 2021 13:56:16 +0000
Message-ID: <127065.rc652715497@nixpkgs.nixlore.dev>
In-Reply-To: <127065.patch.831abe40de70@nixpkgs.nixlore.dev>
References: <127065@nixpkgs.nixlore.dev> <127065.patch.831abe40de70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127065#discussion_r652715497
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -365,7 +365,6 @@ let
>        preferLocalBuild = true;
>      }
>      ''
> -      cat ${php}/etc/php.ini > $out

I would like to see a diff of the file if you would add >> and I believe that this line is important as https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/phpfpm/default.nix#L31 `cat` both files
