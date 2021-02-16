From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.1 -> 2.5
Date: Tue, 16 Feb 2021 04:08:18 +0000
Message-ID: <113255.rc576536914@nixpkgs.nixlore.dev>
In-Reply-To: <113255@nixpkgs.nixlore.dev>
References: <113255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113255#discussion_r576536914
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

Why did you remove this?
