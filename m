From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: support basic auth in location blocks
Date: Tue, 20 Oct 2020 22:21:08 +0000
Message-ID: <101192.rc508874772@nixpkgs.nixlore.dev>
In-Reply-To: <101192.patch.a4b86b2bf5bd@nixpkgs.nixlore.dev>
References: <101192@nixpkgs.nixlore.dev> <101192.patch.a4b86b2bf5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101192#discussion_r508874772
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -243,6 +243,7 @@ in
>    nfs4 = handleTest ./nfs { version = 4; };
>    nghttpx = handleTest ./nghttpx.nix {};
>    nginx = handleTest ./nginx.nix {};
> +  nginx-auth= handleTest ./nginx-auth.nix {};

missing space
