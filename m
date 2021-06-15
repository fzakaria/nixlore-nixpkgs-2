From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sylpheed: Use SNI; fixes TLSv1.3 to imap.gmail.com
Date: Tue, 15 Jun 2021 10:47:25 +0000
Message-ID: <126915.rc651672195@nixpkgs.nixlore.dev>
In-Reply-To: <126915.patch.f28175adcf42@nixpkgs.nixlore.dev>
References: <126915@nixpkgs.nixlore.dev> <126915.patch.f28175adcf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126915#discussion_r651672195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/sylpheed/default.nix b/pkgs/applications/networking/mailreaders/sylpheed/default.nix
> @@ -15,6 +15,17 @@ stdenv.mkDerivation rec {
>      sha256 = "0j9y5vdzch251s264diw9clrn88dn20bqqkwfmis9l7m8vmwasqd";
>    };
>  
> +  patches = [
> +    (fetchurl {

Please use fetchpatch and recalculate the hash.
