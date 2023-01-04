From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Wed, 04 Jan 2023 21:15:31 +0000
Message-ID: <180653.rc1061888941@nixpkgs.nixlore.dev>
In-Reply-To: <180653.rc1061761322@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.rc1061761322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1061888941
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/broker/caf-incubator.nix b/pkgs/applications/networking/ids/zeek/broker/caf-incubator.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ caf ];
> +
> +  cmakeFlags = [
> +    "-DCAF_INC_ENABLE_BB_MODULE=OFF"
> +    "-DCAF_INC_ENABLE_EXAMPLES=OFF"
> +    "-DCAF_INC_ENABLE_TESTING=OFF"

This file is a leftover from an earlier version of this PR. I'll remove.
