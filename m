From: "guillemcanal" <guillemcanal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Wed, 02 Feb 2022 09:13:21 +0000
Message-ID: <157287.c1027729248@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1027729248
X-GitHub-Login: guillemcanal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @jtojnar @drupol One other solution would be to configure the path using `--with-config-file-scan-dir` but I'm not quite sure how to get the path of ` /nix/store/*-php-with-extensions-*/lib`  in `configureFlags`
