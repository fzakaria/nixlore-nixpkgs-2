From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parsedmarc: init at 6.10.0
Date: Wed, 05 Aug 2020 04:33:22 +0000
Message-ID: <92836.rc465466223@nixpkgs.nixlore.dev>
In-Reply-To: <92836.patch.c5acbab761cc@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev> <92836.patch.c5acbab761cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836#discussion_r465466223
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parsedmarc/default.nix b/pkgs/tools/misc/parsedmarc/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildPythonApplication, fetchPypi, mail-parser, expiringdict, xmltodict
> +, lxml, mailsuite, dateparser, geoip2, publicsuffix2, elasticsearch-dsl
> +, kafka-python, tqdm }:

```suggestion
, kafka-python, tqdm }:

```
