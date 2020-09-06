From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Sun, 06 Sep 2020 16:06:05 +0000
Message-ID: <96830.c687828987@nixpkgs.nixlore.dev>
In-Reply-To: <96830@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#issuecomment-687828987
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for all your help.
the modules now only allow password files and provide the default passwords via writeText. i chose not to use the option name `passwordFile` but rather keep `pass` to minimise juggling with the generated json data and keep the modules more maintainable. the provided descriptions and option types should make the usage clear enough.
