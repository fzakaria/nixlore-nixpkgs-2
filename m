From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prosody security
Date: Sat, 15 Jan 2022 09:35:29 +0000
Message-ID: <155039.rc785290621@nixpkgs.nixlore.dev>
In-Reply-To: <155039.patch.4369bebd9a32@nixpkgs.nixlore.dev>
References: <155039@nixpkgs.nixlore.dev> <155039.patch.4369bebd9a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155039#discussion_r785290621
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -397,7 +397,6 @@ in
>    prometheus = handleTest ./prometheus.nix {};
>    prometheus-exporters = handleTest ./prometheus-exporters.nix {};
>    prosody = handleTest ./xmpp/prosody.nix {};
> -  prosodyMysql = handleTest ./xmpp/prosody-mysql.nix {};

Needs to be removed here as well.

https://github.com/NixOS/nixpkgs/blob/b47203b28f5cf1efc4e3476ca8f333db3a2c3223/pkgs/servers/xmpp/prosody/default.nix#L89
