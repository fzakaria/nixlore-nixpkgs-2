From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapfilter: 2.6.16 -> 2.7.5
Date: Wed, 23 Dec 2020 16:30:22 +0000
Message-ID: <107475.rc548041401@nixpkgs.nixlore.dev>
In-Reply-To: <107475.rc548036878@nixpkgs.nixlore.dev>
References: <107475@nixpkgs.nixlore.dev> <107475.rc548036878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107475#discussion_r548041401
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/imapfilter.nix b/pkgs/applications/networking/mailreaders/imapfilter.nix
> @@ -1,27 +1,27 @@
> [...]
> +  version = "2.7.5";
>  
>    src = fetchFromGitHub {
>      owner = "lefcha";
>      repo = "imapfilter";
>      rev = "v${version}";
> -    sha256 = "0f65sg6hhv6778fxwsz4hvarbm97dsb8jj0mg7a9qs273r35pqck";
> +    sha256 = "nbVwbPkNbJz4GHhvOp+QVgiBqKA/HR34p4x3NXJB7ig=";

Yes, I use `nixUnstable` so that's why I get hashes in this format. It's possible to verify I think it's the same hash, but hydra does that too anyway. Why did you send me and others that PATCH BTW?
