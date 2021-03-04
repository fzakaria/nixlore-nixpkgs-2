From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cntr: init
Date: Thu, 04 Mar 2021 10:59:17 +0000
Message-ID: <114241.rc587369092@nixpkgs.nixlore.dev>
In-Reply-To: <114241.rc584881534@nixpkgs.nixlore.dev>
References: <114241@nixpkgs.nixlore.dev> <114241.rc584881534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114241#discussion_r587369092
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -62,6 +62,7 @@ in
>    cjdns = handleTest ./cjdns.nix {};
>    clickhouse = handleTest ./clickhouse.nix {};
>    cloud-init = handleTest ./cloud-init.nix {};
> +  cntr = handleTest ./cntr.nix {};

Thanks, done!
