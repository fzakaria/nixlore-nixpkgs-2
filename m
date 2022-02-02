From: "guillemcanal" <guillemcanal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Wed, 02 Feb 2022 09:45:38 +0000
Message-ID: <157287.c1027755079@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1027755079
X-GitHub-Login: guillemcanal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu I believe that https://gist.github.com/guillemcanal/92f4a97bb31d25522a9a7658a5ff5019 can be adapted to create a regression test. I can be simplified, all we really need is `putenv()` and `proc_open()` to simulate how `composer/xdebug-handler` work
