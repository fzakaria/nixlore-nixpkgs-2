From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Thu, 30 Jul 2020 08:15:25 +0000
Message-ID: <93700.rc462827789@nixpkgs.nixlore.dev>
In-Reply-To: <93700.rc462631975@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev> <93700.rc462631975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#discussion_r462827789
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -531,6 +531,23 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
>       to be used for every display-manager in NixOS.
>      </para>
>     </listitem>
> +  <listitem>

Absolutely, have you seen https://github.com/NixOS/nixpkgs/pull/94166 ? - I've scratched the original notes completely (and used yours - many thanks for that :heart:), as this section should document the incompatibility, so it's only relevant to people already using the service. Let me know if you have any other suggestions or you think it's fine like this. Thanks a million.
