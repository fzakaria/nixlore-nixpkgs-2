From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pv: 1.6.20 -> 1.7.24
Date: Fri, 18 Aug 2023 07:09:33 +0000
Message-ID: <249594.rc1298089316@nixpkgs.nixlore.dev>
In-Reply-To: <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
References: <249594@nixpkgs.nixlore.dev> <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249594#discussion_r1298089316
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
> @@ -6,26 +6,18 @@
> [...]
> -    sha256 = "00y6zla8h653sn4axgqz7rr0x79vfwl62a7gn6lzn607zwg9acg8";
> +    url = "https://www.ivarch.com/programs/sources/pv-${version}.tar.gz";
> +    sha256 = "sha256-O/Q8WAnI1QBm6urqWhFfZQPFejjBUZdbcQqivuhXtl4=";
>    };
>  
> -  patches = [
> -    # Fix build on aarch64-darwin using patch from Homebrew
> -    (fetchpatch {

I think you can also remove the now unused fetchpath import at the top of the file.
