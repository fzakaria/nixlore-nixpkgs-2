From: "osokin" <osokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow linking Nginx modules dynamically
Date: Thu, 05 Oct 2023 19:18:09 +0000
Message-ID: <258260.c1749504074@nixpkgs.nixlore.dev>
In-Reply-To: <258260@nixpkgs.nixlore.dev>
References: <258260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258260#issuecomment-1749504074
X-GitHub-Login: osokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historically `www/nginx` and `www/nginx-devel` ports on FreeBSD built all third-party modules statically only, later all of those modules, including `nginx-otel`,  https://github.com/osokin/nginx-otel/tree/no-cmake, can be built both statically and dynamically.
