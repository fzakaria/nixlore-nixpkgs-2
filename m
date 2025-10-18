From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sat, 18 Oct 2025 01:28:44 +0000
Message-ID: <158513.rc2441506805@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.a1e226bb975f@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.a1e226bb975f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2441506805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1267,6 +1267,7 @@ in
>    public-inbox = runTest ./public-inbox.nix;
>    pufferpanel = runTest ./pufferpanel.nix;
>    pulseaudio = discoverTests (import ./pulseaudio.nix);
> +  pwquality = handleTest ./pwquality.nix { };

Please use runTest
