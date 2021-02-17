From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.1 -> 2.5
Date: Wed, 17 Feb 2021 05:02:45 +0000
Message-ID: <113255.rc577327483@nixpkgs.nixlore.dev>
In-Reply-To: <113255.rc576536914@nixpkgs.nixlore.dev>
References: <113255@nixpkgs.nixlore.dev> <113255.rc576536914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113255#discussion_r577327483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -12,11 +12,9 @@ stdenv.mkDerivation rec {
>      sha256 = "0x6jxwss3wwzbzlwmnwb8yzjk8f9wfawif4f1b74z2qg6hc4r7f6";
>    };
>  
> -  outputs = [ "out" "dev" ];

The output was really empty? Then it can be removed.
