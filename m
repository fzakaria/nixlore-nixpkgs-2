From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: 1.38.0 -> 2.4.0
Date: Sat, 29 Oct 2022 14:36:31 +0000
Message-ID: <198469.rc1008710227@nixpkgs.nixlore.dev>
In-Reply-To: <198469.patch.a05f2f20537e@nixpkgs.nixlore.dev>
References: <198469@nixpkgs.nixlore.dev> <198469.patch.a05f2f20537e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198469#discussion_r1008710227
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7318,9 +7318,6 @@ with pkgs;
>  
>    google-cloud-cpp = callPackage ../development/libraries/google-cloud-cpp {
>      openssl = openssl_1_1;

can we drop this override now?
