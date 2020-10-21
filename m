From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuraft: init at 1.1.2
Date: Wed, 21 Oct 2020 11:45:52 +0000
Message-ID: <101247.rc509210179@nixpkgs.nixlore.dev>
In-Reply-To: <101247.patch.166eadee60ad@nixpkgs.nixlore.dev>
References: <101247@nixpkgs.nixlore.dev> <101247.patch.166eadee60ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101247#discussion_r509210179
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuraft/default.nix b/pkgs/development/libraries/nuraft/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ boost172 asio openssl zlib ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/eBay/NuRaft";
> +    description = "C++ implementation of Raft core logic as a replication library ";

Trailing whitespace.

```suggestion
    description = "C++ implementation of Raft core logic as a replication library";
```
