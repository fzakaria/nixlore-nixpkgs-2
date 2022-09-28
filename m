From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package mod_tls for apache httpd
Date: Wed, 28 Sep 2022 14:56:04 +0000
Message-ID: <129787.c1261038750@nixpkgs.nixlore.dev>
In-Reply-To: <129787@nixpkgs.nixlore.dev>
References: <129787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129787#issuecomment-1261038750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Apache bundles mod_tls as part of the development tree since 2.4.52.
Here are basic docs on usage:
- https://httpd.apache.org/docs/2.4/mod/mod_tls.html
- core developer's proposal for inclusion to tree as experimental module: https://www.mail-archive.com/dev@httpd.apache.org/msg75928.html

It seems like we could modify the apacheHttpd derivation to allow package consumers to try this out:
https://github.com/NixOS/nixpkgs/blob/a81954b818177fc140ebf703572a486944e3187b/pkgs/servers/http/apache-httpd/2.4.nix
