From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neomutt: small fixes that should go to the next release's version bump
Date: Mon, 08 Jun 2020 16:34:53 +0000
Message-ID: <89813.rc436841013@nixpkgs.nixlore.dev>
In-Reply-To: <89813.patch.05272b7363f7@nixpkgs.nixlore.dev>
References: <89813@nixpkgs.nixlore.dev> <89813.patch.05272b7363f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89813#discussion_r436841013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -86,10 +83,8 @@ stdenv.mkDerivation rec {
>      (cd test-files && ./setup.sh)
>  
>      export NEOMUTT_TEST_DIR=$(pwd)/test-files
> -    export LC_ALL="en_US.UTF-8"

Not sure why this was required however at leas on you Linux you can use `C.utf-8`
