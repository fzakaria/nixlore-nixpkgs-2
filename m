From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] himalaya: 0.6.0 -> 0.7.1
Date: Wed, 26 Apr 2023 07:24:49 +0000
Message-ID: <215330.rc1177451862@nixpkgs.nixlore.dev>
In-Reply-To: <215330.rc1102851454@nixpkgs.nixlore.dev>
References: <215330@nixpkgs.nixlore.dev> <215330.rc1102851454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215330#discussion_r1177451862
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -34,12 +36,17 @@ rustPlatform.buildRustPackage rec {
>        openssl
>      ];
>  
> -  # flag added because without end-to-end testing is ran which requires
> -  # additional tooling and servers to test
> +  # TODO: remove this flag once this issue is fixed:
> +  # https://todo.sr.ht/~soywod/pimalaya/36
>    cargoTestFlags = [ "--lib" ];

> By the way, there is a commit help you set up imap test server with `.jar` file in Rust, and the `bob.key` absent in the repo, so I can not help you complete the imap testcase. [yanganto/himalaya-lib@fd2f417](https://github.com/yanganto/himalaya-lib/commit/fd2f417c02df9a6f52fa7fc94c89016898f17824)

Hi @soywod,
I got your email, and here is the commit to help you remove the `.jar`.
Is this patch you mentioned in the email?
