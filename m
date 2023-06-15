From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag: fixup build on aarch64-linux
Date: Thu, 15 Jun 2023 11:40:26 +0000
Message-ID: <237881.rc1230882493@nixpkgs.nixlore.dev>
In-Reply-To: <237881.patch.2281a4b8841b@nixpkgs.nixlore.dev>
References: <237881@nixpkgs.nixlore.dev> <237881.patch.2281a4b8841b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237881#discussion_r1230882493
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stag/default.nix b/pkgs/applications/misc/stag/default.nix
> @@ -11,14 +11,21 @@ stdenv.mkDerivation {
>      sha256 = "1yrzjhcwrxrxq5jj695wvpgb0pz047m88yq5n5ymkcw5qr78fy1v";
>    };
>  
> +  patches = [
> +    # https://github.com/seenaburns/stag/pull/19
> +    (fetchpatch {

Please fetchpatch the individual commits instead. You can keep the PR number comment.
