From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prosody security
Date: Sat, 15 Jan 2022 15:45:11 +0000
Message-ID: <155039.rc785323421@nixpkgs.nixlore.dev>
In-Reply-To: <155039.rc785290621@nixpkgs.nixlore.dev>
References: <155039@nixpkgs.nixlore.dev> <155039.rc785290621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155039#discussion_r785323421
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -397,7 +397,6 @@ in
>    prometheus = handleTest ./prometheus.nix {};
>    prometheus-exporters = handleTest ./prometheus-exporters.nix {};
>    prosody = handleTest ./xmpp/prosody.nix {};
> -  prosodyMysql = handleTest ./xmpp/prosody-mysql.nix {};

https://github.com/NixOS/nixpkgs/pull/155126
