From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: move executables to bin output
Date: Sun, 06 Jun 2021 15:55:16 +0000
Message-ID: <125895.rc646151783@nixpkgs.nixlore.dev>
In-Reply-To: <125895.patch.cddfdc642e06@nixpkgs.nixlore.dev>
References: <125895@nixpkgs.nixlore.dev> <125895.patch.cddfdc642e06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125895#discussion_r646151783
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -24,14 +24,13 @@ stdenv.mkDerivation rec {
>    version = "1.18.4";
>  
>    outputs = [
> -    "out"
> +    "bin"

There needs to be both bin and out.
