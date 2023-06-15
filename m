From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag: fixup build on aarch64-linux
Date: Thu, 15 Jun 2023 21:59:33 +0000
Message-ID: <237881.rc1231573108@nixpkgs.nixlore.dev>
In-Reply-To: <237881.rc1231569247@nixpkgs.nixlore.dev>
References: <237881@nixpkgs.nixlore.dev> <237881.rc1231569247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237881#discussion_r1231573108
X-GitHub-Login: kirillrdy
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

I've concatenated both comments eg `# fix compilation on aarch64 https://github.com/seenaburns/stag/pull/19`
