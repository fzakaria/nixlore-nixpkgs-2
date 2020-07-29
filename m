From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Wed, 29 Jul 2020 22:43:07 +0000
Message-ID: <93700.rc462631975@nixpkgs.nixlore.dev>
In-Reply-To: <93700.patch.a5ba1315c215@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev> <93700.patch.a5ba1315c215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#discussion_r462631975
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -531,6 +531,23 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       to be used for every display-manager in NixOS.
>      </para>
>     </listitem>
> +  <listitem>

Should we add migration steps for existing users?
