From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php74: 7.4.25 -> 7.4.26, php80: 8.0.12 -> 8.0.13
Date: Fri, 19 Nov 2021 18:21:39 +0000
Message-ID: <146488.c974303037@nixpkgs.nixlore.dev>
In-Reply-To: <146488@nixpkgs.nixlore.dev>
References: <146488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146488#issuecomment-974303037
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's failing is the [newly introduced](https://github.com/php/php-src/commit/53f89219abdea49099805562d5020d4e21785d55) test for [this bug(fix)](https://bugs.php.net/bug.php?id=81521). We can either build `xmlreader` with `doCheck = false` or try to figure out why it fails.
