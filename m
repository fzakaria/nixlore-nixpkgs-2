From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Sun, 24 Oct 2021 23:25:15 +0000
Message-ID: <142772.rc735186305@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r735186305
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://computing.llnl.gov/projects/zfp";
> +    description = "Library for random-access compression of floating-point arrays";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.spease ];
> +    # 64-bit only
> +    # No Linux only because actual libzfp doesn't get generated for some reason
> +    platforms = [ "x86_64-darwin" ];

It does not run on Linux at all?
