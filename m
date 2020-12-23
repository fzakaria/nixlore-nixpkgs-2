From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapfilter: 2.6.16 -> 2.7.5
Date: Wed, 23 Dec 2020 16:20:47 +0000
Message-ID: <107475.rc548036878@nixpkgs.nixlore.dev>
In-Reply-To: <107475.patch.7262fb6878d6@nixpkgs.nixlore.dev>
References: <107475@nixpkgs.nixlore.dev> <107475.patch.7262fb6878d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107475#discussion_r548036878
X-GitHub-Login: matthiasbeyer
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

Fun: I just sent out a patch with `sha256 = "0a7f85r3axwclzw1s79zl2l8222nj2gklvvq33w9qv0dz5n71dcx"` to you (and others). Why is this a different hash? Seems to be another encoding, isn't it?
