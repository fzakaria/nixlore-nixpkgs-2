From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: add NixOS test via critest
Date: Mon, 24 Aug 2020 06:24:33 +0000
Message-ID: <96096.rc475367164@nixpkgs.nixlore.dev>
In-Reply-To: <96096.rc475285494@nixpkgs.nixlore.dev>
References: <96096@nixpkgs.nixlore.dev> <96096.rc475285494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96096#discussion_r475367164
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -71,6 +71,7 @@ in
>    convos = handleTest ./convos.nix {};
>    corerad = handleTest ./corerad.nix {};
>    couchdb = handleTest ./couchdb.nix {};
> +  cri-o = handleTest ./cri-o.nix {};

Fixed, thanks! :pray:
